USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DetailedDaily_RestrictedDirectors_StatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author		: Ntokozo Ngwenya
-- Create date	: 22-02-2024
-- Description	: Notify us about Ageing Restricted Suppliers

---  EXEC  [dbo].[DetailedDaily_RestrictedDirectors_StatsNotification] 'CSD Development Mail', 'CSD Info <csd.info@csd.gov.za >'
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[DetailedDaily_RestrictedDirectors_StatsNotification] 
		@email_profile_name varchar (100) = 'CSD Development Mail',
		@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
		AS 
			SET NOCOUNT ON;
			SET ANSI_WARNINGS OFF 
			SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
  
			declare @emailRecipients VARCHAR(500) = '';

		SET @emailRecipients = CASE lower(@@servername)
			WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za; Ntokozo.ngwenya@treasury.gov.za;'
			WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za; CSD.Support@treasury.gov.za; '
			WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
		END

	--------------------------------------------------------------------------
		DECLARE @xml NVARCHAR(MAX)
		DECLARE @body NVARCHAR(MAX)
		DECLARE @Stats TABLE(d VARCHAR(100), Total INT, Failed INT ,FailedPerc INT ,Success INT , SuccessPerc INT)
		DECLARE @StartDate  date =  DATEADD(MONTH, -1, DATEADD(DAY, 1, EOMONTH(GETDATE())));    -- '20210101';

		IF OBJECT_ID('tempdb..#TempDirectors') IS NOT NULL DROP TABLE #TempDirectors
		Create Table #TempDirectors ( d Date null,Failed int null ,FailedPerc int null ,SuccessPerc int null ,Success int null ,Total int null);

			;WITH cte AS (
			Select r.Name ,convert(varchar, RequestDate, 23) as 'DateTime'
					,count(1) as 'Count' ,ISNULL(sum(case when RequestFailed = 1 then 1 end), 0 )  as 'Failed'
					,ISNULL(sum(case when RequestFailed = 1 then 1 end), 0 )  as 'AvFailed'
					,ISNULL(sum(case when RequestFailed = 0 then 1 end), 0 ) as 'Success'
			
			from RemoteServiceRequest rsr with (nolock)
					INNER JOIN RemoteService r with ( nolock) on r.RemoteServiceID = rsr.RemoteServiceID
					where r.RemoteServiceID in (6) 
					and RequestDate >= @StartDate
					group by r.Name,    convert(varchar, RequestDate, 23) )

			 INSERT INTO #TempDirectors( d , Total , Failed  ,FailedPerc  ,Success  , SuccessPerc) -- I have implemented this part 
					SELECT [DateTime] , [Count] AS 'Total', 
					[Failed], CAST(  (([Failed]* 100.00 ) /[Count] ) AS DECIMAL(10,3)) as 'Failed %', 
					[Success],CAST(  (([Success]* 100.00) /[Count] ) AS DECIMAL(10,3)) AS  'Success %'
					FROM  cte  ORDER BY [DateTime] DESC 
  
 					SET @xml = CAST(( SELECT 
					d AS 'td' ,'' , Total AS 'td' ,'' , Failed AS 'td','' , FailedPerc AS 'td' ,'' , Success AS 'td' ,'' , SuccessPerc AS 'td'
					FROM #TempDirectors -- I have implemented this part 
					ORDER BY d DESC 
					FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX)) --- This below varaible caters for the count results --	

									--Get latest restricted supplier effective date
					DECLARE @RestrictedLatestDate DATE;
					DECLARE @DOnetoTwoDays INT;
					DECLARE @DThreeToFourDays INT;
					DECLARE @DFiveToSixDays INT;
					DECLARE @DSevenDays INT;
					DECLARE @DFourteenDays INT;
					DECLARE @DTwentyOneDays INT;
					DECLARE @DThirtyOneDays INT;
					DECLARE @DTotalCount INT ;
					DECLARE @DActiveRecords INT;

					DECLARE @CountOnetoTwoDaysPercent DECIMAL(10,2);
					DECLARE @CountThreeToFourDaysPercent DECIMAL(10,2);
					DECLARE @CountFiveToSixDaysPercent DECIMAL(10,2);
					DECLARE @CountFourteenDaysPercent DECIMAL(10,2);
					DECLARE @CountSevenDaysPercent DECIMAL(10,2);
					DECLARE @CountTwentyOneDaysPercent DECIMAL(10,2);
					DECLARE @CountThirtyOneDaysPercent DECIMAL(10,2);
					DECLARE @SupplierWithOldeestLastVerificationSupplierNo VARCHAR(20);
					DECLARE @OldestLastVerificationDateForSupplier  DATETIME;


					SELECT TOP 1 @RestrictedLatestDate =  EffectiveDate 
					FROM MDRestrictedSuppliers
					WHERE IsActive=1 
					ORDER BY EffectiveDate DESC


					BEGIN

				SELECT DISTINCT TOP 1 (A.SupplierNumber), (F.LastValidationDate) , ROW_NUMBER() OVER(ORDER BY F.LastValidationDate ASC) as #rw
				INTO #TempAgingDirectors
					FROM
					[dbo].[MasterSupplierIdentification] A
					INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
					INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
					INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
															AND D.[IDTypeID] = 1
					INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
															AND E.[Name] <> 'Removed'
					INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
															 AND F.[SupplierFlagTypeID] = 2 -- Restricted
															 AND F.[SubsetID] = 6 -- Members/Directors
															 AND F.LastValidationDate<@RestrictedLatestDate
					WHERE
					A.[IsActive] = 1 AND F.IsActive=1 AND A.SupplierStateID<>2 ;

				END

				IF(SELECT 1 FROM #TempAgingDirectors) > 0
				BEGIN
					SET @OldestLastVerificationDateForSupplier = (SELECT LastValidationDate FROM #TempAgingDirectors)
					SET @SupplierWithOldeestLastVerificationSupplierNo = (SELECT SupplierNumber FROM #TempAgingDirectors)
				END


				BEGIN
						SET @DActiveRecords =(SELECT DISTINCT  COUNT(A.[MasterSupplierIdentificationID])
						FROM
						[dbo].[MasterSupplierIdentification] A
						INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
															AND D.[IDTypeID] = 1
						INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
															AND E.[Name] <> 'Removed'
						INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
															 AND F.[SupplierFlagTypeID] = 2 -- Restricted
															 AND F.[SubsetID] = 6 -- Members/Directors
															 AND f.LastValidationDate<@RestrictedLatestDate
						WHERE
						A.[IsActive] = 1 and a.SupplierStateID<>2) ; 

	
				END

				BEGIN
						SET @DOnetoTwoDays  = (SELECT DISTINCT COUNT(A.[MasterSupplierIdentificationID])
						FROM
						[dbo].[MasterSupplierIdentification] A
						INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
															AND D.[IDTypeID] = 1
						INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
															AND E.[Name] <> 'Removed'
						INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
																 AND F.[SupplierFlagTypeID] = 2 -- Restricted
																 AND F.[SubsetID] = 6 -- Members/Directors
																 AND DATEDIFF(Day, F.[LastValidationDate],GETDATE())  BETWEEN 1 AND 2
																 AND f.LastValidationDate<@RestrictedLatestDate
						WHERE
							A.[IsActive] = 1 AND  A.SupplierStateID<>2);

						Set @CountOnetoTwoDaysPercent=  (@DOnetoTwoDays  *100.00)/ @DActiveRecords ;
				END

				BEGIN
						SET @DThreeToFourDays   = (SELECT DISTINCT  COUNT(A.[MasterSupplierIdentificationID])
						FROM
						[dbo].[MasterSupplierIdentification] A
						INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
																AND D.[IDTypeID] = 1
						INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
																AND E.[Name] <> 'Removed'
						INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
																AND F.[SupplierFlagTypeID] = 2 -- Restricted
																AND F.[SubsetID] = 6 -- Members/Directors
																AND DATEDIFF(Day, F.[LastValidationDate],GETDATE())  BETWEEN 3 AND 4
																AND F.LastValidationDate<@RestrictedLatestDate
						WHERE
							A.[IsActive] = 1 AND A.SupplierStateID <> 2) ;

						Set @CountThreeToFourDaysPercent =  (@DThreeToFourDays *100.00)/ @DActiveRecords ;
				END


				BEGIN
						SET @DFiveToSixDays   = (SELECT DISTINCT COUNT(A.[MasterSupplierIdentificationID])
						FROM
						[dbo].[MasterSupplierIdentification] A
						INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
																AND D.[IDTypeID] = 1
						INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
																AND E.[Name] <> 'Removed'
						INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
																AND F.[SupplierFlagTypeID] = 2 -- Restricted
																AND F.[SubsetID] = 6 -- Members/Directors
																AND DATEDIFF(Day, F.[LastValidationDate],GETDATE())  BETWEEN 5 AND 6
																AND F.LastValidationDate<@RestrictedLatestDate
						WHERE
							A.[IsActive] = 1 AND A.SupplierStateID <> 2);

						Set  @CountFiveToSixDaysPercent=  (@DFiveToSixDays *100.00)/ @DActiveRecords ;
				END

				BEGIN
						SET @DSevenDays   = (SELECT DISTINCT  COUNT(A.[MasterSupplierIdentificationID])
						FROM
						[dbo].[MasterSupplierIdentification] A
						INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
																AND D.[IDTypeID] = 1
						INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
																AND E.[Name] <> 'Removed'
						INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
																AND F.[SupplierFlagTypeID] = 2 -- Restricted
																AND F.[SubsetID] = 6 -- Members/Directors
																AND DATEDIFF(Day, F.[LastValidationDate],GETDATE())  BETWEEN 7 AND 13
																AND f.LastValidationDate<@RestrictedLatestDate
						WHERE
							A.[IsActive] = 1 AND A.SupplierStateID <> 2) ;

						Set @CountSevenDaysPercent=  (@DSevenDays *100.00)/ @DActiveRecords ;
				END

				BEGIN
						SET @DFourteenDays = (SELECT DISTINCT  COUNT(A.[MasterSupplierIdentificationID])
						FROM
						[dbo].[MasterSupplierIdentification] A
						INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
																AND D.[IDTypeID] = 1
						INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
																AND E.[Name] <> 'Removed'
						INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
																AND F.[SupplierFlagTypeID] = 2 -- Restricted
																AND F.[SubsetID] = 6 -- Members/Directors
																AND DATEDIFF(Day, F.[LastValidationDate],GETDATE()) BETWEEN 14 AND 20
																AND f.LastValidationDate<@RestrictedLatestDate
						WHERE
							A.[IsActive] = 1 AND A.SupplierStateID <> 2) ;

						Set @CountFourteenDaysPercent=  (@DFourteenDays  *100.00)/ @DActiveRecords ;
				END


				BEGIN
						SET @DTwentyOneDays  = (SELECT DISTINCT COUNT( A.[MasterSupplierIdentificationID])
						FROM
						[dbo].[MasterSupplierIdentification] A
						INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
																AND D.[IDTypeID] = 1
						INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
																AND E.[Name] <> 'Removed'
						INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
																AND F.[SupplierFlagTypeID] = 2 -- Restricted
																AND F.[SubsetID] = 6 -- Members/Directors
																AND DATEDIFF(Day, F.[LastValidationDate],GETDATE()) BETWEEN 21 AND 30
																AND f.LastValidationDate<@RestrictedLatestDate
						WHERE
							A.[IsActive] = 1 AND A.SupplierStateID <> 2);

						Set @CountTwentyOneDaysPercent= (@DTwentyOneDays  *100.00)/ @DActiveRecords ;
				END


				BEGIN
						SET @DThirtyOneDays  = (SELECT DISTINCT  COUNT(A.[MasterSupplierIdentificationID])
						FROM
						[dbo].[MasterSupplierIdentification] A
						INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID]
						INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID]
																AND D.[IDTypeID] = 1
						INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID]
																AND E.[Name] <> 'Removed'
						INNER JOIN [dbo].[MasterSupplierFlag] F ON F.[MasterSubsetID] = D.[MasterOwnershipID]
																AND F.[SupplierFlagTypeID] = 2 -- Restricted
																AND F.[SubsetID] = 6 -- Members/Directors
																AND DATEDIFF(Day, F.[LastValidationDate],GETDATE()) > 30
																AND f.LastValidationDate<@RestrictedLatestDate
						WHERE
							A.[IsActive] = 1 AND A.SupplierStateID <> 2);

						Set @CountThirtyOneDaysPercent =  (@DThirtyOneDays  *100.00)/ @DActiveRecords ;
				END

				BEGIN
					SET @DTotalCount = (@DOnetoTwoDays + @DThreeToFourDays + @DFiveToSixDays + @DSevenDays + @DFourteenDays+ @DTwentyOneDays + @DThirtyOneDays );
				END

					
				--We are passing the data from all the computed areas and variable declaration to our body this is rendered through html
				SET @body ='<html><body> 

				<p>'+ '<strong>' +'Oldest LastVerificationDate for Active Restricted Directors:'+'</strong>'+' '+' '+ Cast(isnull(@OldestLastVerificationDateForSupplier,0) as varchar(max))  + ' </p> 

				<p>'+'<strong>' +'Restricted Directors with oldest lastVerification date:'+'</strong>'+' '+' ' +Cast(isnull(@SupplierWithOldeestLastVerificationSupplierNo,0) as varchar(max))+ ' </p>

				<br>
					<p>
						<table border = 1> 
		
						<tr>
						<th>'+ 'Age analysis of '+' '+ ' '+Cast(isnull(@DActiveRecords,0) as varchar(10))+ -- I have implemented this part 
						' '+' ' +''+'active record(s)'+'</th>
						<th> Count</th>
						<th> Percentage</th>
						</tr>

						<tr>
						<td>Last Verification 1 - 2 days</td>
						<td>'+CAST( isnull(@DOnetoTwoDays,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountOneToTwoDaysPercent,0) as varchar(10)) + '%'+ '</td>
						
						</tr>

						<tr>
						<td>Last Verification 3 - 4 days</td>
						<td>'+CAST( isnull(@DThreeToFourDays ,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountThreeToFourDaysPercent,0) as varchar(10)) + '%'+  '</td>
						
						</tr>

						<tr>
						<td>Last Verification 5 - 6 days</td>
						<td>'+CAST( isnull(@DFiveToSixDays ,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountFivetoSixDaysPercent,0) as varchar(10)) + '%'+  '</td>
						
						</tr>

						<tr>
						<td>Last Verification >= 7 days</td>
						<td>' +CAST( isnull(@DSevenDays,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountSevenDaysPercent,0) as varchar(10)) + '%'+ '</td>
						</tr>

						<tr>
						<td>Last Verification >= 14 days</td>
						<td>'+CAST( isnull(@DFourteenDays,0) as varchar(10)) +'</td>
						<td>'+CAST( isnull(@CountFourteenDaysPercent,0) as varchar(10)) + '%'+ '</td>
						</tr>

						<tr>
						<td>Last Verification >= 21 days</td>
						<td>'+CAST( ISNULL(@DTwentyOneDays,0) as varchar(10)) +'</td>
						<td>'+CAST( ISNULL(@CountTwentyOneDaysPercent,0) as varchar(10)) + '%'+ '</td>
						</tr>

						<tr>
						<td>Last Verification >= 31 days</td>
						<td>'+CAST( ISNULL(@DThirtyOneDays,0) AS VARCHAR(10)) +'</td>
						<td>'+CAST( ISNULL(@CountThirtyOneDaysPercent,0) AS VARCHAR(10)) + '%'+ '</td>
						
						</tr>
							<tfoot><tr><th id="total" colspan="1" style="text-align: left;" >Total</th><td>' + CAST( ISNULL(@DThirtyOneDays +@DTwentyOneDays
							+@DFourteenDays+@DSevenDays+@DFiveToSixDays +@DThreeToFourDays+ @DOnetoTwoDays,0) AS VARCHAR(20)) 
							+'</td>
						</tfoot>
						</table>
		 
					</p>

					<table border = 1>  

					<tr>
					<th> Date </th> 
					<th> Total </th> 
					<th> Failed </th>
					<th> Failed % </th>
					<th> Success </th>
					<th> Success %</th>
					</tr>	'

			 --Here Im selecting all the data from the TempTable2 and ,computing the avarages respectively

				Declare @TotalAvg decimal = (SELECT AVG(Total) AS TotalAvg FROM #TempDirectors);
				Declare @FailedAvg decimal  = (SELECT AVG(Failed) AS FailedAvg FROM  #TempDirectors);
				Declare @FailedPercAvg decimal(10,2) = (SELECT AVG(FailedPerc) AS FailedPercAvg FROM #TempDirectors);
				Declare @SuccessPercAvg decimal(10,2) = (SELECT AVG(SuccessPerc) AS SuccessPercAvg FROM  #TempDirectors);
				Declare @SuccessAvg decimal (10,2) = (SELECT AVG(Success) AS SuccessAvg FROM  #TempDirectors);

				SET @body = @body + isnull(@xml,'') + 
					
				 '</tr></tbody>'+
				'<tfoot><tr><th id="total" colspan="1" style="text-align: left;" >Average to date   
				 :</th><td>'+ CAST( isnull(@TotalAvg,0) AS VARCHAR(10))  +'</td>
				 <td>'+ CAST( isnull(@FailedAvg ,0) AS VARCHAR(10))  +'</td>
				 <td>'+ CAST( isnull(@FailedPercAvg,0) AS VARCHAR(10))  +'</td>
				 <td>'+ CAST( isnull(@SuccessAvg,0) AS VARCHAR(10))  +'</td>
				 <td>'+ CAST( isnull(@SuccessPercAvg,0) AS VARCHAR(10))  +'</td></tr></tfoot>' +'</table>
				<br><br></body></html> '
	
			---select @body			 

				DECLARE @subject nvarchar(max)
				SET @subject = 'Restricted Directors Stats for  ' +  FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')+  '  Time  '  +  FORMAT ( GETDATE(), 'hh:mm' ) 
	 
				EXEC msdb.dbo.sp_send_dbmail 
				---@from_address = 'CSD Team<csd.support@treasury.gov.za>',
				@profile_name ='DBMail', 
				@recipients= @emailRecipients,
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML' ;

				DROP TABLE #TempAgingDirectors;
				DROP TABLE #TempDirectors;
GO

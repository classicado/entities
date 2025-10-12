USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DetailedDaily_RestrictedSuppliers_StatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author		: Ntokozo Ngwenya
-- Create date	: 22-02-2024
-- Description	: Notify us about Ageing Restricted Suppliers

---  EXEC  [dbo].[DetailedDaily_RestrictedSuppliers_StatsNotification] 'CSD Development Mail', 'CSD Info <csd.info@csd.gov.za >'
-- =================================================================================================== 
CREATE  PROCEDURE [dbo].[DetailedDaily_RestrictedSuppliers_StatsNotification] 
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

		IF OBJECT_ID('tempdb..#TempRestricted') IS NOT NULL DROP TABLE #TempRestricted
		Create Table #TempRestricted ( d Date null,Failed int null ,FailedPerc int null ,SuccessPerc int null ,Success int null ,Total int null);

			;WITH cte AS (
			Select r.Name ,convert(varchar, RequestDate, 23) as 'DateTime'
					,count(1) as 'Count' ,ISNULL(sum(case when RequestFailed = 1 then 1 end), 0 )  as 'Failed'
					,ISNULL(sum(case when RequestFailed = 1 then 1 end), 0 )  as 'AvFailed'
					,ISNULL(sum(case when RequestFailed = 0 then 1 end), 0 ) as 'Success'
			
			from RemoteServiceRequest rsr with (nolock)
					INNER JOIN RemoteService r with ( nolock) on r.RemoteServiceID = rsr.RemoteServiceID
					where r.RemoteServiceID in (2) 
					and RequestDate >= @StartDate
					group by r.Name,    convert(varchar, RequestDate, 23) )

			 INSERT INTO #TempRestricted ( d , Total , Failed  ,FailedPerc  ,Success  , SuccessPerc) -- I have implemented this part 
					SELECT [DateTime] , [Count] AS 'Total', 
					[Failed], CAST(  (([Failed]* 100.00 ) /[Count] ) AS DECIMAL(10,3)) as 'Failed %', 
					[Success],CAST(  (([Success]* 100.00) /[Count] ) AS DECIMAL(10,3)) AS  'Success %'
					FROM  cte  ORDER BY [DateTime] DESC 
  
 					SET @xml = CAST(( SELECT 
					d AS 'td' ,'' , Total AS 'td' ,'' , Failed AS 'td','' , FailedPerc AS 'td' ,'' , Success AS 'td' ,'' , SuccessPerc AS 'td'
					FROM #TempRestricted  -- I have implemented this part 
					ORDER BY d DESC 
					FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX)) --- This below varaible caters for the count results --	

			
				---Get latest restricted supplier effective date
				DECLARE @RestrictedLatestDate DATE;
				DECLARE @OnetoTwoDays INT;
				DECLARE @ThreeToFourDays INT;
				DECLARE @FiveToSixDays INT;
				DECLARE @SevenDays INT;
				DECLARE @FourteenDays INT;
				DECLARE @TwentyOneDays INT;
				DECLARE @ThirtyOneDays INT;
				DECLARE @TotalCount INT ;
				DECLARE @ActiveRecords INT;

				---Get the percentage of the results computation
				DECLARE @CountOneToTwoPercent DECIMAL(10,2);
				DECLARE @CountThreeToFourPercent DECIMAL(10,2); 
				DECLARE @CountFivetoSixPercent DECIMAL(10,2); 
				DECLARE @CountSevenPercent DECIMAL(10,2); 
				DECLARE @CountFourteenPercent DECIMAL(10,2); 
				DECLARE @CountTwentyOnePercent DECIMAL(10,2); 
				DECLARE @CountThirtyOnePercent DECIMAL(10,2);
				DECLARE @CountCurrentDatePercent DECIMAL(10,2); ---Newly declared variable 03-11-2023 

				SELECT TOP 1 @RestrictedLatestDate = EffectiveDate 
				FROM MDRestrictedSuppliers
				WHERE IsActive=1 
				ORDER BY EffectiveDate DESC

				BEGIN

				IF OBJECT_ID('tempdb..#TempAging') IS NOT NULL DROP TABLE #TempAging

				SELECT DISTINCT TOP 1 (A.SupplierNumber), (D.LastValidationDate) , ROW_NUMBER() OVER(ORDER BY D.LastValidationDate ASC) AS #rw
						INTO #TempAging
						FROM dbo.MasterSupplierIdentification A WITH(NOLOCK)
						,dbo.MasterSupplierDetail B  WITH(NOLOCK)
						,dbo.LinkMasterSupplierSupplierFlag C WITH(NOLOCK)
						,dbo.MasterSupplierFlag D  WITH(NOLOCK)

						WHERE A.[IsActive] = 1 AND A.SupplierStateID<>2
						AND B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID AND B.IDTypeID IN (1,4)
						AND C.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
						AND D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
						AND D.[SupplierFlagTypeID] = 2 -- Restricted
						AND D.[SubsetID] = 1 -- Supplier Identification
						AND D.LastValidationDate< @RestrictedLatestDate

						ORDER BY D.LastValidationDate ASC

				END

						DECLARE @SupplierWithOldeestLastVerificationSupplierNo  VARCHAR(100) = 	(SELECT SupplierNumber FROM  #TempAging)

						DECLARE @OldestLastVerificationDateForSupplier DATETIME = (SELECT LastValidationDate FROM  #TempAging)

				BEGIN
						SET @ActiveRecords  = (SELECT DISTINCT COUNT(A.MasterSupplierIdentificationID)
						FROM dbo.MasterSupplierIdentification A WITH(NOLOCK)
						,dbo.MasterSupplierDetail B  WITH(NOLOCK)
						,dbo.LinkMasterSupplierSupplierFlag C WITH(NOLOCK)
						,dbo.MasterSupplierFlag D  WITH(NOLOCK)

						WHERE A.[IsActive] = 1 AND A.SupplierStateID<>2
						AND B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID AND B.IDTypeID IN (1,4)
						AND C.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
						AND D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
						AND D.[SupplierFlagTypeID] = 2 -- Restricted
						AND D.[SubsetID] = 1 -- Supplier Identification
						AND D.LastValidationDate< @RestrictedLatestDate ) ;
						
				END


				BEGIN
						SET @OnetoTwoDays  = (SELECT DISTINCT COUNT(A.MasterSupplierIdentificationID)
						FROM dbo.MasterSupplierIdentification A WITH(NOLOCK)
						,dbo.MasterSupplierDetail B  WITH(NOLOCK)
						,dbo.LinkMasterSupplierSupplierFlag C WITH(NOLOCK)
						,dbo.MasterSupplierFlag D  WITH(NOLOCK)

						WHERE A.[IsActive] = 1 AND A.SupplierStateID<>2
						AND B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID AND B.IDTypeID IN (1,4)
						AND C.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
						AND D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
						AND D.[SupplierFlagTypeID] = 2 -- Restricted
						AND D.[SubsetID] = 1 -- Supplier Identification
						AND DATEDIFF(Day, D.[LastValidationDate],GETDATE())  BETWEEN 1 AND 2
						AND D.LastValidationDate< @RestrictedLatestDate ) ;

						Set @CountOneToTwoPercent =  (@OnetoTwoDays * 100.00)/ @ActiveRecords ;
				END

				BEGIN
						SET @ThreeToFourDays = (SELECT DISTINCT COUNT(A.MasterSupplierIdentificationID)
						FROM dbo.MasterSupplierIdentification A WITH(NOLOCK)
						,dbo.MasterSupplierDetail B  WITH(NOLOCK)
						,dbo.LinkMasterSupplierSupplierFlag C WITH(NOLOCK)
						,dbo.MasterSupplierFlag D  WITH(NOLOCK)

						WHERE A.[IsActive] = 1 AND A.SupplierStateID<>2
						AND B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID AND B.IDTypeID IN (1,4)
						AND C.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
						AND D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
						AND D.[SupplierFlagTypeID] = 2 -- Restricted
						AND D.[SubsetID] = 1 -- Supplier Identification
						AND DATEDIFF(DAY, D.[LastValidationDate],GETDATE())   BETWEEN 3 AND 4
						AND D.LastValidationDate< @RestrictedLatestDate ) ;

					Set @CountThreeToFourPercent = (@ThreeToFourDays *100.00)/ @ActiveRecords ;
				END

	  
				BEGIN
						SET  @FiveToSixDays = (SELECT DISTINCT COUNT(A.MasterSupplierIdentificationID)
						FROM dbo.MasterSupplierIdentification A WITH(NOLOCK)
						,dbo.MasterSupplierDetail B  WITH(NOLOCK)
						,dbo.LinkMasterSupplierSupplierFlag C WITH(NOLOCK)
						,dbo.MasterSupplierFlag D  WITH(NOLOCK)

						WHERE A.[IsActive] = 1 AND A.SupplierStateID<>2
						AND B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID AND B.IDTypeID IN (1,4)
						AND C.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
						AND D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
						AND D.[SupplierFlagTypeID] = 2 -- Restricted
						AND D.[SubsetID] = 1 -- Supplier Identification
						AND DATEDIFF(DAY, D.[LastValidationDate],GETDATE())   BETWEEN 5 AND 6
						AND D.LastValidationDate< @RestrictedLatestDate );

						Set @CountFivetoSixPercent=   (@FiveToSixDays *100.00)/ @ActiveRecords ;
				END


				BEGIN
						SET  @SevenDays = (SELECT DISTINCT COUNT(A.MasterSupplierIdentificationID)
						FROM dbo.MasterSupplierIdentification A WITH(NOLOCK)
						,dbo.MasterSupplierDetail B  WITH(NOLOCK)
						,dbo.LinkMasterSupplierSupplierFlag C WITH(NOLOCK)
						,dbo.MasterSupplierFlag D  WITH(NOLOCK)

						WHERE A.[IsActive] = 1 AND A.SupplierStateID<>2
						AND B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID AND B.IDTypeID IN (1,4)
						AND C.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
						AND D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
						AND D.[SupplierFlagTypeID] = 2 -- Restricted
						AND D.[SubsetID] = 1 -- Supplier Identification
						AND DATEDIFF(DAY, D.[LastValidationDate],GETDATE())  BETWEEN 7 AND 13
						AND D.LastValidationDate< @RestrictedLatestDate ) ;

						Set @CountSevenPercent = (@SevenDays *100.00)/ @ActiveRecords ;
				END

				BEGIN

						SET  @FourteenDays =(SELECT DISTINCT COUNT(A.MasterSupplierIdentificationID)
						
						FROM dbo.MasterSupplierIdentification A WITH(NOLOCK)
						,dbo.MasterSupplierDetail B  WITH(NOLOCK)
						,dbo.LinkMasterSupplierSupplierFlag C WITH(NOLOCK)
						,dbo.MasterSupplierFlag D  WITH(NOLOCK)

						WHERE A.[IsActive] = 1 AND A.SupplierStateID<>2
						AND B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID AND B.IDTypeID IN (1,4)
						AND C.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
						AND D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
						AND D.[SupplierFlagTypeID] = 2 -- Restricted
						AND D.[SubsetID] = 1 -- Supplier Identification
						AND DATEDIFF(DAY, D.[LastValidationDate],GETDATE())   BETWEEN 14 AND 20
						AND D.LastValidationDate< @RestrictedLatestDate );

						Set @CountFourteenPercent = (@FourteenDays *100.00)/ @ActiveRecords ;

				END

				BEGIN
						SET  @TwentyOneDays = (SELECT DISTINCT COUNT(A.MasterSupplierIdentificationID)
						FROM dbo.MasterSupplierIdentification A WITH(NOLOCK)
						,dbo.MasterSupplierDetail B  WITH(NOLOCK)
						,dbo.LinkMasterSupplierSupplierFlag C WITH(NOLOCK)
						,dbo.MasterSupplierFlag D  WITH(NOLOCK)

						WHERE A.[IsActive] = 1 AND A.SupplierStateID<>2
						AND B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID AND B.IDTypeID IN (1,4)
						AND C.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
						AND D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
						AND D.[SupplierFlagTypeID] = 2 -- Restricted
						AND D.[SubsetID] = 1 -- Supplier Identification
						AND DATEDIFF(DAY, D.[LastValidationDate],GETDATE())  BETWEEN 21 AND 30
						AND D.LastValidationDate< @RestrictedLatestDate ) ;

						Set @CountTwentyOnePercent= (@TwentyOneDays *100.00)/ @ActiveRecords ;
				END

				BEGIN

						SET  @ThirtyOneDays = (SELECT DISTINCT COUNT(A.MasterSupplierIdentificationID)
						FROM dbo.MasterSupplierIdentification A WITH(NOLOCK)
						,dbo.MasterSupplierDetail B  WITH(NOLOCK)
						,dbo.LinkMasterSupplierSupplierFlag C WITH(NOLOCK)
						,dbo.MasterSupplierFlag D  WITH(NOLOCK)

						WHERE A.[IsActive] = 1 AND A.SupplierStateID<>2
						AND B.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID AND B.IDTypeID IN (1,4)
						AND C.MasterSupplierIdentificationID = A.MasterSupplierIdentificationID
						AND D.[MasterSupplierFlagID] = C.[MasterSupplierFlagID]
						AND D.[SupplierFlagTypeID] = 2 -- Restricted
						AND D.[SubsetID] = 1 -- Supplier Identification
						AND DATEDIFF(DAY, D.[LastValidationDate],GETDATE())  > 30
						AND D.LastValidationDate< @RestrictedLatestDate ) ;

						Set @CountThirtyOnePercent =  (@ThirtyOneDays *100.00)/ @ActiveRecords ;
				END
				

				BEGIN
					SET @TotalCount = @OnetoTwoDays + @ThreeToFourDays + @FiveToSixDays + @SevenDays + @FourteenDays+ @TwentyOneDays + @ThirtyOneDays 
				END

					
				--We are passing the data from all the computed areas and variable declaration to our body this is rendered through html
				SET @body ='<html><body> 

				<p>'+ '<strong>' +'Oldest LastVerificationDate for Active Restricted suppliers:'+'</strong>'+' '+' '+ Cast(isnull(@OldestLastVerificationDateForSupplier,0) as varchar(max))  + ' </p> 

				<p>'+'<strong>' +'Restricted Supplier with oldest lastVerification date:'+'</strong>'+' '+' ' +Cast(isnull(@SupplierWithOldeestLastVerificationSupplierNo,0) as varchar(max))+ ' </p>

				<br>
					<p>
						<table border = 1> 
		
						<tr>
						<th>'+ 'Age analysis of '+' '+ ' '+Cast(isnull(@ActiveRecords,0) as varchar(10))+ -- I have implemented this part 
						' '+' ' +''+'active record(s)'+'</th>
						<th> Count</th>
						<th> Percentage</th>
						</tr>

						<tr>
						<td>Last Verification 1 - 2 days</td>
						<td>'+CAST( isnull(@OnetoTwoDays,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountOneToTwoPercent,0) as varchar(10)) + '%'+ '</td>
						
						</tr>

						<tr>
						<td>Last Verification 3 - 4 days</td>
						<td>'+CAST( isnull(@ThreeToFourDays ,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountThreeToFourPercent,0) as varchar(10)) + '%'+  '</td>
						
						</tr>

						<tr>
						<td>Last Verification 5 - 6 days</td>
						<td>'+CAST( isnull(@FiveToSixDays ,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountFivetoSixPercent,0) as varchar(10)) + '%'+  '</td>
						
						</tr>

						<tr>
						<td>Last Verification >= 7 days</td>
						<td>' +CAST( isnull(@SevenDays,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountSevenPercent,0) as varchar(10)) + '%'+ '</td>
						</tr>

						<tr>
						<td>Last Verification >= 14 days</td>
						<td>'+CAST( isnull(@FourteenDays,0) as varchar(10)) +'</td>
						<td>'+CAST( isnull(@CountFourteenPercent,0) as varchar(10)) + '%'+ '</td>
						</tr>

						<tr>
						<td>Last Verification >= 21 days</td>
						<td>'+CAST( ISNULL(@TwentyOneDays,0) as varchar(10)) +'</td>
						<td>'+CAST( ISNULL(@CountTwentyOnePercent,0) as varchar(10)) + '%'+ '</td>
						</tr>

						<tr>
						<td>Last Verification >= 31 days</td>
						<td>'+CAST( ISNULL(@ThirtyOneDays,0) AS VARCHAR(10)) +'</td>
						<td>'+CAST( ISNULL(@CountThirtyOnePercent,0) AS VARCHAR(10)) + '%'+ '</td>
						
						</tr>
							<tfoot><tr><th id="total" colspan="1" style="text-align: left;" >Total</th><td>' + CAST( ISNULL(@ThirtyOneDays +@TwentyOneDays
							+@FourteenDays+@SevenDays+@FiveToSixDays +@ThreeToFourDays+ @OnetoTwoDays,0) AS VARCHAR(20)) 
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

				Declare @TotalAvg decimal = (SELECT AVG(Total) AS TotalAvg FROM  #TempRestricted);
				Declare @FailedAvg decimal  = (SELECT AVG(Failed) AS FailedAvg FROM  #TempRestricted);
				Declare @FailedPercAvg decimal(10,2) = (SELECT AVG(FailedPerc) AS FailedPercAvg FROM  #TempRestricted);
				Declare @SuccessPercAvg decimal(10,2) = (SELECT AVG(SuccessPerc) AS SuccessPercAvg FROM  #TempRestricted);
				Declare @SuccessAvg decimal = (SELECT AVG(Success) AS SuccessAvg FROM  #TempRestricted);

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
				SET @subject = 'Restricted Suppliers Stats for  ' +  FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')+  '  Time  '  +  FORMAT ( GETDATE(), 'hh:mm' ) 
	 
				EXEC msdb.dbo.sp_send_dbmail 
				---@from_address = 'CSD Team<csd.support@treasury.gov.za>',
				@profile_name ='DBMail', 
				@recipients= @emailRecipients,
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML' ;

				DROP TABLE #TempAging;
				DROP TABLE #TempRestricted;
GO

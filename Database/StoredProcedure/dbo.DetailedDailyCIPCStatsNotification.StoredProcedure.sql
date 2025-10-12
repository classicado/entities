USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DetailedDailyCIPCStatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description: Mphoke Mashabela Updated the this proc

--Udpate Date: 06-11-2023

-- [dbo].[DetailedDailyCIPCStatsNotification]  'CSD Development Mail',  'CSD Info <csd.info@csd.gov.za >'
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[DetailedDailyCIPCStatsNotification] 
		@email_profile_name varchar (100) = 'CSD Development Mail',
		@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
		AS 
			SET NOCOUNT ON;
			SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
  
			declare @emailRecipients VARCHAR(500) = '';

		SET @emailRecipients = CASE lower(@@servername)
			WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
			WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;CSD.Support@treasury.gov.za'
			WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
		END

	--SET @emailRecipients =  'Nokwanda.Ximba@treasury.gov.za;';
	 --SET @emailRecipients =  'adolf.mapadimeng@treasury.gov.za';
 
	--------------------------------------------------------------------------
		DECLARE @xml NVARCHAR(MAX)
		DECLARE @body NVARCHAR(MAX)
		DECLARE @Stats TABLE(d VARCHAR(100), Total INT, Failed INT ,FailedPerc INT ,Success INT , SuccessPerc INT)
		DECLARE @StartDate  date =  DATEADD(MONTH, -1, DATEADD(DAY, 1, EOMONTH(GETDATE())));    -- '20210101';

		IF OBJECT_ID('tempdb..#MyTempTable2') IS NOT NULL DROP TABLE #MyTempTable2
		Create Table #MyTempTable2 ( d Date null,Failed int null ,FailedPerc int null ,SuccessPerc int null ,Success int null ,Total int null);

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

			 INSERT INTO #MyTempTable2 ( d , Total , Failed  ,FailedPerc  ,Success  , SuccessPerc) -- I have implemented this part 
					select [DateTime] , [Count] as 'Total', 
					[Failed], cast(  (([Failed]* 100.00 ) /[Count] ) as decimal(10,3)) as 'Failed %', 
					[Success],cast(  (([Success]* 100.00) /[Count] ) as decimal(10,3)) as 'Success %'
				from cte  order by [DateTime] DESC 
  
 					SET @xml = CAST(( SELECT 
					d AS 'td' ,'' , Total AS 'td' ,'' , Failed AS 'td','' , FailedPerc AS 'td' ,'' , Success AS 'td' ,'' , SuccessPerc AS 'td'
					FROM #MyTempTable2  -- I have implemented this part 
					order by d DESC 
					FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX)) --- This below varaible caters for the count results --	
				
				Declare @CountTwoDays int;
				Declare @CountLessFive int; 
				Declare @CountLessSix int; 
				Declare @CountGreaterSeven int; 
				Declare @CountEqulsGreterFourteen int; 
				Declare @CountEqulsGreterTwentyOne int; 
				Declare @CountEqulsGreterThirtyOne int; 
				Declare @CurrentDate int; --Newly delcared current date

			---Get the percentage of the results computation
				Declare @CountPercent decimal(10,2);
				Declare @CountLessFivePercent decimal(10,2); 
				Declare @CountLessSixPercent decimal(10,2); 
				Declare @CountGreaterSevenPercent decimal(10,2); 
				Declare @CountEqulsGreterFourteenPercent decimal(10,2); 
				Declare @CountEqulsGreterTwentyOnePercent decimal(10,2); 
				Declare @CountEqulsGreterThirtyOnePercent decimal(10,2);
				Declare @CountCurrentDatePercent decimal(10,2); ---Newly declared variable 03-11-2023 


				
   
			CREATE TABLE #tmp_Datatable ( LastValidationDate Datetime, SupplierNumber VARCHAR(30), colnumber int )
			INSERT INTO #tmp_Datatable
			SELECT Top 1(A.LastValidationDate ), A.SupplierNumber , ROW_NUMBER() OVER(ORDER BY A.LastValidationDate ASC) as #rw

								FROM (SELECT MIN( msd.LastValidationDate) LastValidationDate, msi.SupplierNumber   
								FROM [dbo].[MasterSupplierIdentification] msi with(nolock),[dbo].[MasterSupplierDetail] msd with(nolock)
							
								where
								msd.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID] 
								and msd.[SupplierClassificationID] = 4 -- CIPC Company [Failed]* 100.00 ) /[Count]
								AND DATEDIFF(Day,msd.[LastValidationDate],GETDATE())  >=0
								AND msi.[IsActive] = 1
								AND msi.SupplierStateID <>2 
								Group by msd.LastValidationDate, msi.SupplierNumber
								 
								 ) A 

				Declare @SupplierWithOldeestLastVerificationSupplierNo  varchar(100) = 	(SELECT SupplierNumber FROM  #tmp_Datatable)

				Declare @OldestLastVerificationDateForSupplier datetime = (SELECT LastValidationDate FROM  #tmp_Datatable)

				DROP TAble #tmp_Datatable

				Declare @ActiveRecords int= (SELECT cast(COUNT(A.[MasterSupplierIdentificationID]) as varchar(20)) [Count]
						FROM (SELECT DISTINCT A.[MasterSupplierIdentificationID]
						FROM  [dbo].[MasterSupplierIdentification] A with(nolock)
						INNER JOIN [dbo].[MasterSupplierDetail] B with(nolock) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
                                AND B.[SupplierClassificationID] = 4 -- CIPC Company
						WHERE
						A.[IsActive] = 1 and a.SupplierStateID<>2) A)


				---Declare @CountTotalCount int;
				Declare @CountTotalPercentage int;  --I have put this on hold for now 

				Begin
				set @CurrentDate = (SELECT cast(COUNT(A.[MasterSupplierIdentificationID]) as varchar(20)) [Count]
									FROM
									(SELECT DISTINCT
										A.[MasterSupplierIdentificationID]
									 FROM
										[dbo].[MasterSupplierIdentification] A with(nolock)
										INNER JOIN [dbo].[MasterSupplierDetail] B with(nolock) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
                                                    AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                                    AND DATEDIFF(Day,B.[LastValidationDate],GETDATE()) = 0
										WHERE
										A.[IsActive] = 1 and a.SupplierStateID<>2) A)

						Set @CountCurrentDatePercent= ISNULL((@CurrentDate *100.00)/ @ActiveRecords,0);    
						--set @CountTotalCount = @CurrentDate ;
				end
			
				Begin
						set @CountTwoDays = (SELECT cast(COUNT(A.[MasterSupplierIdentificationID]) as varchar(20)) [Count]
									FROM
									(SELECT DISTINCT
										A.[MasterSupplierIdentificationID]
									 FROM
										[dbo].[MasterSupplierIdentification] A with(nolock)
										INNER JOIN [dbo].[MasterSupplierDetail] B with(nolock) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
                                                    AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                                    AND DATEDIFF(Day,B.[LastValidationDate],GETDATE())  between 1 and 2
										WHERE
										A.[IsActive] = 1 AND a.SupplierStateID<>2) A)

							Set  @CountPercent = ISNULL( (@CountTwoDays*100.00)/ @ActiveRecords, 0);   --- Implemeted this lines of code 03-11-2023 
							--set @CountTotalCount = @CountTwoDays ;
				end
	
				Begin
						set @CountLessFive  = (SELECT cast(COUNT(A.[MasterSupplierIdentificationID]) as varchar(20)) [Count]
									FROM
					
									(SELECT DISTINCT
										A.[MasterSupplierIdentificationID]
									 FROM
										[dbo].[MasterSupplierIdentification] A with(nolock)
										INNER JOIN [dbo].[MasterSupplierDetail] B with(nolock) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
                                                AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                               AND DATEDIFF(Day,B.[LastValidationDate],GETDATE())  between 3 and 4
										WHERE
										A.[IsActive] = 1 AND a.SupplierStateID<>2) A)

 
						Set @CountLessFivePercent= ISNULL( (@CountLessFive *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
						--SET @CountTotalCount = @CountLessFive ;
						
				end

  				Begin
						set @CountLessSix = (SELECT cast(COUNT(A.[MasterSupplierIdentificationID]) as varchar(20)) [Count]
									FROM
									(SELECT DISTINCT
										A.[MasterSupplierIdentificationID]
									 FROM
										[dbo].[MasterSupplierIdentification] A with(nolock)
										INNER JOIN [dbo].[MasterSupplierDetail] B with(nolock) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
                                                 AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                                 AND DATEDIFF(Day,B.[LastValidationDate],GETDATE()) between 5 and 6
										WHERE
										A.[IsActive] = 1 AND a.SupplierStateID<>2) A)
					

						Set @CountLessSixPercent=  ISNULL((@CountLessSix *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
						---set @CountTotalCount = @CountLessSix ;
					

				end

				Begin
						set @CountGreaterSeven =  (SELECT cast(COUNT(A.[MasterSupplierIdentificationID]) as varchar(20)) [Count]
									FROM
									(SELECT DISTINCT
										A.[MasterSupplierIdentificationID]
									 FROM
										[dbo].[MasterSupplierIdentification] A with(nolock)
										INNER JOIN [dbo].[MasterSupplierDetail] B with(nolock) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
                                                 AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                                 AND DATEDIFF(Day,B.[LastValidationDate],GETDATE()) between 7 and 13
										WHERE
										A.[IsActive] = 1 AND a.SupplierStateID<>2) A)
				
						Set @CountGreaterSevenPercent= ISNULL((@CountGreaterSeven *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
						--set @CountTotalCount = @CountGreaterSeven;
				end


				Begin
						set @CountEqulsGreterFourteen =  (SELECT cast(COUNT(A.[MasterSupplierIdentificationID]) as varchar(20)) [Count]
									FROM
									(SELECT DISTINCT
										A.[MasterSupplierIdentificationID]
									 FROM
										[dbo].[MasterSupplierIdentification] A with(nolock)
										INNER JOIN [dbo].[MasterSupplierDetail] B with(nolock) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
                                              AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                              AND DATEDIFF(Day,B.[LastValidationDate],GETDATE()) between 14 and 20
										WHERE
										A.[IsActive] = 1 AND a.SupplierStateID<>2) A)
					
					    Set @CountEqulsGreterFourteenPercent=  ISNULL( (@CountEqulsGreterFourteen *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
						--set @CountTotalCount = @CountEqulsGreterFourteen ;
				end

				Begin
					set @CountEqulsGreterTwentyOne =  (SELECT cast(COUNT(A.[MasterSupplierIdentificationID]) as varchar(20)) [Count]
									FROM
									(SELECT DISTINCT
										A.[MasterSupplierIdentificationID]
									 FROM
										[dbo].[MasterSupplierIdentification] A with(nolock)
										INNER JOIN [dbo].[MasterSupplierDetail] B with(nolock) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
                                              AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                              AND DATEDIFF(Day,B.[LastValidationDate],GETDATE())   between 21 and 30
										WHERE
										A.[IsActive] = 1 AND a.SupplierStateID<>2) A)

					Set @CountEqulsGreterTwentyOnePercent= isnull( (@CountEqulsGreterTwentyOne *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
					--set @CountTotalCount = @CountEqulsGreterTwentyOne ;
				 end
	 
				Begin
					set @CountEqulsGreterThirtyOne =  (SELECT cast(COUNT(A.[MasterSupplierIdentificationID]) as varchar(20)) [Count]
									FROM
									(SELECT DISTINCT
										A.[MasterSupplierIdentificationID]
									 FROM
										[dbo].[MasterSupplierIdentification] A with(nolock)
										INNER JOIN [dbo].[MasterSupplierDetail] B with(nolock) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
                                               AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                               AND DATEDIFF(Day,B.[LastValidationDate],GETDATE())  >= 31 
										WHERE
										A.[IsActive] = 1
										AND a.SupplierStateID<>2) A)
					
					Set @CountEqulsGreterThirtyOnePercent= isnull((@CountEqulsGreterThirtyOne *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023 
					--set @CountTotalCount = @CountEqulsGreterThirtyOne;		
			end
					
				--We are passing the data from all the computed areas and variable declaration to our body this is rendered through html
				SET @body ='<html><body> 

				<p>'+ '<strong>' +'Oldest LastVerificationDate for CIPC SI active suppliers:'+'</strong>'+' '+' '+ Cast(isnull(@OldestLastVerificationDateForSupplier,0) as varchar(max))  + '</p> 

				<p>'+'<strong>' +'Supplier with oldest lastVerification date:'+'</strong>'+' '+' ' +Cast(isnull(@SupplierWithOldeestLastVerificationSupplierNo,0) as varchar(max))+ ' </p>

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
						<td>Last Verification(Current Date)</td>
						<td>'+CAST( isnull(@CurrentDate,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountCurrentDatePercent,0) as varchar(30)) + '%'+ '</td>  
						
						</tr>

						<tr>
						<td>Last Verification 1 - 2 days</td>
						<td>'+CAST( isnull(@CountTwoDays,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountPercent,0) as varchar(10)) + '%'+ '</td>
						
						</tr>

						<tr>
						<td>Last Verification 3 - 4 days</td>
						<td>'+CAST( isnull(@CountLessFive ,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountLessFivePercent,0) as varchar(10)) + '%'+  '</td>
						
						</tr>

						<tr>
						<td>Last Verification 5 - 6 days</td>
						<td>'+CAST( isnull(@CountLessSix ,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountLessSixPercent,0) as varchar(10)) + '%'+  '</td>
						
						</tr>

						<tr>
						<td>Last Verification >= 7 days</td>
						<td>'+CAST( isnull(@CountGreaterSeven,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountGreaterSevenPercent,0) as varchar(10)) + '%'+ '</td>
						</tr>

						<tr>
						<td>Last Verification >= 14 days</td>
						<td>'+CAST( isnull(@CountEqulsGreterFourteen,0) as varchar(10)) +'</td>
						<td>'+CAST( isnull(@CountEqulsGreterFourteenPercent,0) as varchar(10)) + '%'+ '</td>
						</tr>

						<tr>
						<td>Last Verification >= 21 days</td>
						<td>'+CAST( isnull(@CountEqulsGreterTwentyOne,0) as varchar(10)) +'</td>
						<td>'+CAST( isnull(@CountEqulsGreterTwentyOnePercent,0) as varchar(10)) + '%'+ '</td>  
						</tr>

						<tr>
						<td>Last Verification >= 31 days</td>
						<td>'+CAST( isnull(@CountEqulsGreterThirtyOne,0) as varchar(10)) +'</td>
						<td>'+CAST( isnull(@CountEqulsGreterThirtyOnePercent,0) as varchar(10)) + '%'+ '</td>
						
						</tr>
							<tfoot><tr><th id="total" colspan="1" style="text-align: left;" >Total</th><td>'+CAST( isnull( @CurrentDate + @CountTwoDays + @CountLessFive  + @CountLessSix + @CountGreaterSeven + @CountEqulsGreterFourteen + @CountEqulsGreterTwentyOne + @CountEqulsGreterThirtyOne,0) as varchar(10)) 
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

				Declare @TotalAvg decimal = (SELECT AVG(Total) AS TotalAvg FROM #MyTempTable2);
				Declare @FailedAvg decimal  = (SELECT AVG(Failed) AS FailedAvg FROM #MyTempTable2);
				Declare @FailedPercAvg decimal(10,2) = (SELECT AVG(FailedPerc) AS FailedPercAvg FROM #MyTempTable2);
				Declare @SuccessPercAvg decimal(10,2) = (SELECT AVG(SuccessPerc) AS SuccessPercAvg FROM #MyTempTable2);
				Declare @SuccessAvg decimal = (SELECT AVG(Success) AS SuccessAvg FROM #MyTempTable2);

				SET @body = @body + isnull(@xml,'') + 
					
				 '</tr></tbody>'+
				'<tfoot><tr><th id="total" colspan="1" style="text-align: left;" >Average to date   
				 :</th><td>'+ CAST( isnull(@TotalAvg,0) as varchar(10))   +'</td>
				 <td>'+ CAST( isnull(@FailedAvg ,0) as varchar(10))  +'</td>
				 <td>'+ CAST( isnull(@FailedPercAvg,0) as varchar(10))  +'</td>
				 <td>'+ CAST( isnull(@SuccessAvg,0) as varchar(10))  +'</td>
				 <td>'+ CAST( isnull(@SuccessPercAvg,0) as varchar(10))  +'</td></tr></tfoot>' +'</table>

				<br><br>

					</body></html> '
	
			---select @body			 
 --------------------------------------------------------------------------

				DECLARE @subject nvarchar(max)
				SET @subject = 'CIPC SI Daily Stats for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 
	 
				EXEC msdb.dbo.sp_send_dbmail 
				--   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
				@profile_name ='DBMail', 
				@recipients= @emailRecipients,
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML' ;
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DetailedDailyCIPCDIRNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mphoke Mashabela 
-- Create date: 2023-11-09
-- Description:	CIPC DIR Stored Proc
-- =============================================
CREATE PROCEDURE [dbo].[DetailedDailyCIPCDIRNotification]
@email_profile_name varchar (100) = 'CSD Development Mail',
		@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
	 AS 
  
		SET NOCOUNT ON;

		SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
  
		declare @emailRecipients VARCHAR(500) = '';

		SET @emailRecipients =  
		CASE lower(@@servername)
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
		DECLARE @Stats TABLE(d VARCHAR(100), Total INT, Failed INT ,FailedPerc decimal(10,2) ,Success INT , SuccessPerc decimal(10,2) --, AvFailed INT

	 
		)
	-- The variable declarartion the receipients end here....

	DECLARE @StartDate  date =  DATEADD(MONTH, -1, DATEADD(DAY, 1, EOMONTH(GETDATE())));    -- '20210101';

		IF OBJECT_ID('tempdb..#MyTempTable2') IS NOT NULL DROP TABLE #MyTempTable2
			Create Table #MyTempTable2 (
					d Date null
				   ,Failed int null
				   ,FailedPerc decimal(10,2) null
				   ,SuccessPerc decimal(10,2) null
				   ,Success int null
				   ,Total int null
          
					);

				;WITH cte AS (

					Select 
						 r.Name
						,convert(varchar, RequestDate, 23) as 'DateTime'
						,count(1) as 'Count'
						,ISNULL(sum(case when RequestFailed = 1 then 1 end), 0 )  as 'Failed'
						,ISNULL(sum(case when RequestFailed = 1 then 1 end), 0 )  as 'AvFailed'
						,ISNULL(sum(case when RequestFailed = 0 then 1 end), 0 ) as 'Success'
			
						from RemoteServiceRequest rsr with ( nolock)
						INNER JOIN RemoteService r with ( nolock) on r.RemoteServiceID = rsr.RemoteServiceID
						where r.RemoteServiceID in (2,6,10,11,13) 
						and RequestDate >= @StartDate
						group by r.Name,    convert(varchar, RequestDate, 23)
		 
	)

	--select * from RemoteService
	--where RemoteServiceID = 1 and RequestDate <= GETDATE()
				
		

	
				 --select * from MasterSupplierIdentification 
				 --where SupplierStateID =1  and IsActive = 1   

				-- select * from RemoteService


	---Im inserting data into a temporary table that was created #MyTempTable2 

	   INSERT INTO #MyTempTable2 ( d , Total , Failed  ,FailedPerc  ,Success  , SuccessPerc) -- I have implemented this part 

				select [DateTime] , [Count] as 'Total', 
				[Failed], cast(  (([Failed]* 100.00 ) /[Count] ) as decimal(10,2)) as 'Failed %', 
				[Success],cast(  (([Success]* 100.00) /[Count] ) as decimal(10,2)) as 'Success %'
	
				 from cte  

					order by [DateTime] DESC 
  
 					SET @xml = CAST(( SELECT 
					d AS 'td'
					,'' , Total AS 'td'
					,'' , Failed AS 'td'
					,'' , FailedPerc  AS 'td'
					,'' , Success AS 'td'
					,'' , SuccessPerc  AS 'td'
			

	 --I have created a temprary table called MyTempTable2 below to temporary store the data results
	
				FROM #MyTempTable2  -- I have implemented this part 
				 order by d DESC 
				FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
							
				--- This below varaible caters for the count results --	
				
				Declare @Count int;
				Declare @CountLessFive int; 
				Declare @CountLessSix int; 
				Declare @CountGreaterSeven int; 
				Declare @CountEqulsGreterFourteen int; 
				Declare @CountEqulsGreterTwentyOne int; 
				Declare @CountEqulsGreterThirtyOne int; 
				Declare @CurrentDate int; --Newly delcared current date

			---Get the percentage of the results computation
				Declare @CountPercent DECIMAL(10,2);
				Declare @CountLessFivePercent DECIMAL(10,2);
				Declare @CountLessSixPercent DECIMAL(10,2); 
				Declare @CountGreaterSevenPercent DECIMAL(10,2); 
				Declare @CountEqulsGreterFourteenPercent DECIMAL(10,2); 
				Declare @CountEqulsGreterTwentyOnePercent DECIMAL(10,2); 
				Declare @CountEqulsGreterThirtyOnePercent DECIMAL(10,2);
				Declare @CountCurrentDatePercent DECIMAL(10,2); ---Newly declared variable 03-11-2023 
				Declare @OldestLastVerificationDateForSupplier datetime = (select top 1 D.LastValidationDate
   																	FROM 
      																   [dbo].[MasterSupplierIdentification] A 
	   																	INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
	                                                  																   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
	   																	INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
	   																	INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
	                                            																 AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate])) <=  GETDATE()
																		INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

				    																 WHERE 
				       																	A.[IsActive] = 1 
																		AND IsSIImport=1 -- THIS EXCLUSED ALL THE OWNERS THAT ARE CAPTURED MANUALLY AND NOT ORIGINATE FROM CIP 
				 																 and a.SupplierStateID<>2 ) --This supplier Id belongs to SARS 
						

				Declare @ActiveRecords int ; 

				Declare @SupplierWithOldeestLastVerificationSupplierNo  varchar(100) = 	(select top 1 A.SupplierNumber
   																				FROM 
      																		   [dbo].[MasterSupplierIdentification] A 
	   																			INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
	                                                  																		   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
	   																			INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
	   																			INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
	                                            																		 AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate])) <=  GETDATE()
																				INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

	    																		 WHERE 
		       																			A.[IsActive] = 1 
																				AND IsSIImport=1 -- THIS EXCLUSED ALL THE OWNERS THAT ARE CAPTURED MANUALLY AND NOT ORIGINATE FROM CIP 
		 																		 and a.SupplierStateID<>2 ) --This supplier Id belongs to SARS 

		  --select * from MasterSupplierDetail


				 ---Overall counts computation
				Declare @CountTotalCount int;

				---Declare the total Percentage count

				-- I have implemeted this part but its not yet active I will commend it out 

						Declare @CountTotalPercentage int;  --I have put this on hold for now 
				
				-- I have implemeted this part but its not yet active I will commend it out 


				--The condition that determines the days range starts here.... We are starting with the days range

				Begin
						set @CurrentDate = (select Count(A.[IsActive]) 
   										FROM 
      									   [dbo].[MasterSupplierIdentification] A 
   										INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
                                                  									   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
   										INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
   										INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
                                            										-- AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate]))=  GETDATE() 
																					and (DATEPART(DAY,  D.[LastValidationDate]) <= GETDATE()  )
										INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

    										 WHERE 
       											A.[IsActive] = 1 
										AND IsSIImport=1 
 										 and a.SupplierStateID<>2 ) 
				end
			
				Begin
						set @Count = (select Count(A.[IsActive]) 
   										FROM 
      									   [dbo].[MasterSupplierIdentification] A 
   										INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
                                                  									   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
   										INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
   										INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
                                            										-- AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate]))  <= 2
																						and (DATEPART(DAY,  D.[LastValidationDate]) <= 2  )
										INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

    										 WHERE 
       											A.[IsActive] = 1 
										AND IsSIImport=1 
 										 and a.SupplierStateID<>2 ) --This supplier Id belongs to SARS 
					
				end
	
				Begin
						set @CountLessFive  = (select Count(A.[IsActive]) 
   										FROM 
      									   [dbo].[MasterSupplierIdentification] A 
   										INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
                                                  									   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
   										INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
   										INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
                                            										 --AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate])) between 3 and 4 
																				and (DATEPART(DAY,  D.[LastValidationDate]) between 3 and 4  )
										INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

    										 WHERE 
       											A.[IsActive] = 1 
										AND IsSIImport=1 
 										 and a.SupplierStateID<>2 ) --This supplier Id belongs to SARS 
						
				end

  				Begin
						set @CountLessSix = (select Count(A.[IsActive]) 
   										FROM 
      									   [dbo].[MasterSupplierIdentification] A 
   										INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
                                                  									   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
   										INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
   										INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
                                            										 --AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate])) between 5 and 6 
																				and (DATEPART(DAY,  D.[LastValidationDate]) between 5 and 6 )
										INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

    										 WHERE 
       											A.[IsActive] = 1 
										AND IsSIImport=1 
 										 and a.SupplierStateID<>2 ) --This supplier Id belongs to SARS 
			
				end

				Begin
						set @CountGreaterSeven = (select Count(A.[IsActive]) 
   										FROM 
      									   [dbo].[MasterSupplierIdentification] A 
   										INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
                                                  									   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
   										INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
   										INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
                                            										 --AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate])) between 7 and 13
				
																				and (DATEPART(DAY,  D.[LastValidationDate]) between 7 and 13)
										INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

    										 WHERE 
       											A.[IsActive] = 1 
										AND IsSIImport=1 
 										 and a.SupplierStateID<>2 ) --This supplier Id belongs to SARS 
						
						
				end

				Begin
						set @CountEqulsGreterFourteen = (select Count(A.[IsActive]) 
   										FROM 
      									   [dbo].[MasterSupplierIdentification] A 
   										INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
                                                  									   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
   										INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
   										INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
                                            										 
										--AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate])) between 14 and 20 
										and (DATEPART(DAY,  D.[LastValidationDate]) between 14 and 20 )
										INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

    										 WHERE 
       											A.[IsActive] = 1 
										AND IsSIImport=1 
 										 and a.SupplierStateID<>2 ) --This supplier Id belongs to SARS 

				end

				Begin
						set @CountEqulsGreterTwentyOne = (select Count(A.[IsActive]) 
   										FROM 
      									   [dbo].[MasterSupplierIdentification] A 
   										INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
                                                  									   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
   										INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
   										INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
                                            										 --AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate])) between 21 and 30
																						and (DATEPART(DAY,  D.[LastValidationDate]) between 21 and 30 )
										INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

    										 WHERE 
       											A.[IsActive] = 1 
										AND IsSIImport=1 
 										 and a.SupplierStateID<>2 ) --This supplier Id belongs to SARS 

				 end
	 
				Begin
						 set @CountEqulsGreterThirtyOne = (select Count(A.[IsActive]) 
   										FROM 
      									   [dbo].[MasterSupplierIdentification] A 
   										INNER JOIN [dbo].[MasterSupplierDetail] B ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
                                                  									   AND B.[SupplierClassificationID] = 4 -- CIPC Company 
   										INNER JOIN [dbo].[LinkMasterSupplierOwnership] C ON C.[MasterSupplierID] = A.[MasterSupplierIdentificationID] 
   										INNER JOIN [dbo].[MasterOwnership] D ON D.[MasterOwnershipID] = C.[MasterOwnershipID] 
                                            										 --AND ABS(DATEDIFF(DAY, GETDATE(), D.[LastValidationDate])) >=31 
																		and (DATEPART(DAY,  D.[LastValidationDate]) >=31  )
										INNER JOIN [dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = D.[DirectorStatusID] 

    										 WHERE 
       											A.[IsActive] = 1 
										AND IsSIImport=1 
 										 and a.SupplierStateID<>2 )  --This supplier Id belongs to SARS 

					end

					---The calulcations 

							set @ActiveRecords =  (@CurrentDate+ @Count+ @CountLessFive+ @CountLessSix + @CountGreaterSeven +  @CountEqulsGreterFourteen + @CountEqulsGreterTwentyOne + @CountEqulsGreterThirtyOne);

							Set @CountCurrentDatePercent= (@CurrentDate *100.00)/@ActiveRecords    --- Implemeted this lines of code 03-11-2023 
			
							Set @CountEqulsGreterThirtyOnePercent= ( @CountEqulsGreterThirtyOne *100.00)/ @ActiveRecords   --- Implemeted this lines of code 03-11-2023 

						 	Set @CountEqulsGreterTwentyOnePercent=  (@CountEqulsGreterTwentyOne *100.00)/@ActiveRecords    --- Implemeted this lines of code 03-11-2023
						 
							Set @CountEqulsGreterFourteenPercent=  (@CountEqulsGreterFourteen *100.00)/@ActiveRecords   --- Implemeted this lines of code 03-11-2023

							Set @CountGreaterSevenPercent=  (@CountGreaterSeven *100.00)/@ActiveRecords   --- Implemeted this lines of code 03-11-2023

							Set @CountLessSixPercent=  (@CountLessSix *100.00)/@ActiveRecords ;   --- Implemeted this lines of code 03-11-2023

							Set @CountLessFivePercent=  (@CountLessFive *100.00)/ @ActiveRecords   --- Implemeted this lines of code 03-11-2023
					
							Set  @CountPercent =  (@Count*100.00)/@ActiveRecords    --- Implemeted this lines of code 03-11-2023 
					
					--End of of the calculations 


					
				--We are passing the data from all the computed areas and variable declaration to our body this is rendered through html
				SET @body ='<html><body> 

				<p>'+ '<strong>' +'Oldest LastVerificationDate for CIPC DIR SI active suppliers:'+'</strong>'+' '+' '+ Cast(isnull(@OldestLastVerificationDateForSupplier,0) as varchar(max))  + '</p> 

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
						<td>' +CAST( isnull(@CountCurrentDatePercent,0) as varchar(50)) + '%'+ '</td>
						
						</tr>

						<tr>
						<td>Last Verification 1 - 2 days</td>
						<td>'+CAST( isnull(@Count,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountPercent,0) as varchar(50)) + '%'+ '</td>
						
						</tr>

						<tr>
						<td>Last Verification 3 - 4 days</td>
						<td>'+CAST( isnull(@CountLessFive ,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountLessFivePercent,0) as varchar(50)) + '%'+  '</td>
						
						</tr>

						<tr>
						<td>Last Verification 5 - 6 days</td>
						<td>'+CAST( isnull(@CountLessSix ,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountLessSixPercent,0) as varchar(50)) + '%'+  '</td>
						
						</tr>

						<tr>
						<td>Last Verification >= 7 days</td>
						<td>'+CAST( isnull(@CountGreaterSeven,0) as varchar(10)) +'</td>
						<td>' +CAST( isnull(@CountGreaterSevenPercent,0) as varchar(50)) + '%'+ '</td>
						
						</tr>

						<tr>
						<td>Last Verification >= 14 days</td>
						<td>'+CAST( isnull(@CountEqulsGreterFourteen,0) as varchar(10)) +'</td>
						<td>'+CAST( isnull(@CountEqulsGreterFourteenPercent,0) as varchar(50)) + '%'+ '</td>
						
						</tr>

						<tr>
						<td>Last Verification >= 21 days</td>
						<td>'+CAST( isnull(@CountEqulsGreterTwentyOne,0) as varchar(10)) +'</td>
						<td>'+CAST( isnull(@CountEqulsGreterTwentyOnePercent,0) as varchar(50)) + '%'+ '</td>
						
						</tr>

						<tr>
						<td>Last Verification >= 31 days</td>
						<td>'+CAST( isnull(@CountEqulsGreterThirtyOne,0) as varchar(10)) +'</td>
						<td>'+CAST( isnull(@CountEqulsGreterThirtyOnePercent,0) as varchar(50)) + '%'+ '</td>
						
						</tr>
							<tfoot><tr><th id="total" colspan="1" style="text-align: left;" >Total</th><td>'+CAST( isnull(@CountEqulsGreterThirtyOne +@CountEqulsGreterTwentyOne
							+@CountEqulsGreterFourteen+@CountGreaterSeven+@CountLessSix +@CountLessFive+ @Count+@CurrentDate,0) as varchar(10)) 
			
			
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
				Declare @FailedAvg decimal = (SELECT AVG(Failed) AS FailedAvg FROM #MyTempTable2);
				Declare @FailedPercAvg decimal(10,2) = (SELECT AVG(FailedPerc) AS FailedPercAvg FROM #MyTempTable2);
				Declare @SuccessPercAvg decimal(10,2) = (SELECT AVG(SuccessPerc) AS SuccessPercAvg FROM #MyTempTable2);
				Declare @SuccessAvg decimal = (SELECT AVG(Success) AS SuccessAvg FROM #MyTempTable2);

			  ---Looping through ends here....
	

	-- Compute the counts and percentage depending on the days as per the spec selecting all the results from the MasterAccreditation table 


				SET @body = @body + isnull(@xml,'') + 
					
				 '</tr></tbody>'+
				'<tfoot><tr><th id="total" colspan="1" style="text-align: left;" >Average to date   
				 :</th><td>'+ CAST( isnull(@TotalAvg,0) as varchar(12))   +'</td>
				 <td>'+ CAST( isnull(@FailedAvg ,0) as varchar(12))  +'</td>
				 <td>'+ CAST( isnull(@FailedPercAvg,0) as varchar(12))  +'</td>
				 <td>'+ CAST( isnull(@SuccessAvg,0) as varchar(12))  +'</td>
				 <td>'+ CAST( isnull(@SuccessPercAvg,0) as varchar(12))  +'</td></tr></tfoot>' +'</table>

				<br><br>

					</body></html> '
	
			--select @body
			
 --------------------------------------------------------------------------

				DECLARE @subject nvarchar(max)
				SET @subject = 'CIPC DIR Hourly Stats for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 

				EXEC msdb.dbo.sp_send_dbmail 
				--   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
				@profile_name ='DBMail', 
				@recipients= @emailRecipients,
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML' ;
GO

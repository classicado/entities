USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DetailedDailyCIPC_BBBEEStatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mphoke Mashabela 
-- Create date: 2023-11-07
-- Description:	This stored proc gets dailys stats for sars 
-- [dbo].[DetailedDailyCIPC_BBBEEStatsNotification] 'CSD Development Mail','CSD Info <csd.info@csd.gov.za >'
-- =============================================
																									   
CREATE PROCEDURE [dbo].[DetailedDailyCIPC_BBBEEStatsNotification]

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
		DECLARE @Stats TABLE(d VARCHAR(100), Total INT, Failed INT ,FailedPerc decimal(10,2) ,Success INT , SuccessPerc decimal(10,2) --, AvFailed INT
																									   

		)
	-- The variable declarartion the receipients end here....

		DECLARE @StartDate  date =  DATEADD(MONTH, -1, DATEADD(DAY, 1, EOMONTH(GETDATE())));    -- '20210101';
																 
																							   
																			
																		  
  
											  
																						 
								  
								  
														 

		IF OBJECT_ID('tempdb..#MyTempBbbeeTable1') IS NOT NULL DROP TABLE #MyTempBbbeeTable1
			Create Table #MyTempBbbeeTable1 (
					d Date null
				   ,Failed int null
				   ,FailedPerc decimal(10,2) null
				   ,SuccessPerc decimal(10,2) null
				   ,Success int null
				   ,Total int null );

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
						 where r.RemoteServiceID in (13) 
						 and RequestDate >= @StartDate
						 group by r.Name,    convert(varchar, RequestDate, 23) )

	   INSERT INTO #MyTempBbbeeTable1 ( d , Total , Failed  ,FailedPerc  ,Success  , SuccessPerc) -- I have implemented this part 

				select [DateTime] , [Count] as 'Total', 
				[Failed], cast(  (([Failed]* 100.00 ) /[Count] ) as decimal(10,2)) as 'Failed %', 
				[Success],cast(  (([Success]* 100.00) /[Count] ) as decimal(10,2)) as 'Success %'
	
				 from cte order by [DateTime] DESC 
  
 					SET @xml = CAST(( SELECT 
					d AS 'td'
					,'' , Total AS 'td'
					,'' , Failed AS 'td'
					,'' , FailedPerc  AS 'td'
					,'' , Success AS 'td'
					,'' , SuccessPerc  AS 'td'
			

	 --I have created a temprary table called MyTempTable2 below to temporary store the data results
	
				FROM #MyTempBbbeeTable1  -- I have implemented this part 
				 order by d DESC 
				FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
							
				--- This below varaible caters for the count results --	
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


				
			IF OBJECT_ID('tempdb..#tmp_Datatable1') IS NOT NULL DROP TABLE #tmp_Datatable1
			CREATE TABLE #tmp_Datatable1 (LastValidationDate Datetime, SupplierNumber VARCHAR(30), colnumber int )
			INSERT INTO #tmp_Datatable1
								SELECT Top 1 (Ab.LastValidationDate ), Ab.SupplierNumber , ROW_NUMBER() OVER(ORDER BY Ab.LastValidationDate ASC) as #rw
								FROM (SELECT MIN( mbd.LastValidationDate) LastValidationDate, msi.SupplierNumber   
								FROM [dbo].[MasterSupplierDetail] msd WITH(NOLOCK)
								INNER JOIN [dbo].[MasterSupplierIdentification] msi  WITH(NOLOCK) ON msi.[MasterSupplierIdentificationID] = msd.[MasterSupplierIdentificationID]
								INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails lmbd WITH(NOLOCK) ON lmbd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
								INNER JOIN [dbo].MasterBBBEEDEtails mbd WITH(NOLOCK) ON mbd.MasterBBBEEDetailsID = lmbd.MasterBBBEEDetailsID
								AND mbd.CertificateTypeID = 3
								--AND mbd.BBBEEStatusID = 1
								WHERE  msd.[SupplierClassificationID] = 4 -- CIPC Company [Failed]* 100.00 ) /[Count]
								AND DATEDIFF(DAY,mbd.[LastValidationDate],GETDATE())  >=0
								AND msi.[IsActive] = 1
								AND msi.SupplierStateID <>2 
								GROUP BY mbd.LastValidationDate, msi.SupplierNumber
								--ORDER BY  mbd.LastValidationDate ASC
							
								 ) Ab GROUP BY Ab.LastValidationDate, Ab.SupplierNumber

				Declare @SupplierWithOldeestLastVerificationSupplierNo  varchar(100) = 	(SELECT SupplierNumber FROM  #tmp_Datatable1)

				Declare @OldestLastVerificationDateForSupplier datetime = (SELECT LastValidationDate FROM  #tmp_Datatable1)

				---DROP TAble #tmp_Datatable1

				Declare @ActiveRecords int=   (SELECT DISTINCT COUNT(A.[MasterSupplierIdentificationID])
											FROM [dbo].[MasterSupplierDetail] B with(nolock)
									
											INNER JOIN [dbo].[MasterSupplierIdentification] A with(nolock) ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
											INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails lmbd with(nolock) ON lmbd.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
											INNER JOIN [dbo].MasterBBBEEDEtails mbd with(nolock) ON mbd.MasterBBBEEDetailsID = lmbd.MasterBBBEEDetailsID
                                                AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                                 WHERE  DATEDIFF(Day, mbd.[LastValidationDate],GETDATE()) > 0
												AND mbd.CertificateTypeID = 3
												---AND mbd.BBBEEStatusID = 1
												 AND A.[IsActive] = 1 
												and A.SupplierStateID<>2 ) 


				---Declare @CountTotalCount int;
				Declare @CountTotalPercentage int;  --I have put this on hold for now 

				
			
				Begin
						set @CountTwoDays = (SELECT DISTINCT COUNT(A.[MasterSupplierIdentificationID])
									 FROM [dbo].[MasterSupplierDetail] B with(nolock)
										
										INNER JOIN [dbo].[MasterSupplierIdentification] A with(nolock) ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
										INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails lmbd with(nolock) ON lmbd.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
										INNER JOIN [dbo].MasterBBBEEDEtails mbd with(nolock) ON mbd.MasterBBBEEDetailsID = lmbd.MasterBBBEEDetailsID
                                                    AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                                   
										WHERE  DATEDIFF(Day, mbd.[LastValidationDate],GETDATE()) BETWEEN 1 AND 2
												AND mbd.CertificateTypeID = 3
												--AND mbd.BBBEEStatusID = 1
												AND A.[IsActive] = 1 
												and a.SupplierStateID<>2 ) 

							Set  @CountPercent = ISNULL( (@CountTwoDays*100.00)/ @ActiveRecords, 0);   --- Implemeted this lines of code 03-11-2023 
							--set @CountTotalCount = @CountTwoDays ;
				end
	
				Begin
						set @CountLessFive  = (SELECT DISTINCT Count(A.[MasterSupplierIdentificationID])
									 FROM [dbo].[MasterSupplierDetail] B with(nolock)
										
										INNER JOIN [dbo].[MasterSupplierIdentification] A with(nolock) ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
										INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails lmbd with(nolock) ON lmbd.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
										INNER JOIN [dbo].MasterBBBEEDEtails mbd with(nolock) ON mbd.MasterBBBEEDetailsID = lmbd.MasterBBBEEDetailsID
                                                    AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                                   
										WHERE  DATEDIFF(Day, mbd.[LastValidationDate],GETDATE()) BETWEEN 3 AND 4
												AND mbd.CertificateTypeID = 3
												--AND mbd.BBBEEStatusID = 1
												AND A.[IsActive] = 1 
												and a.SupplierStateID<>2 ) 

 
						Set @CountLessFivePercent= ISNULL( (@CountLessFive *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
						--SET @CountTotalCount = @CountLessFive ;
						
				end

  				Begin
						set @CountLessSix =  (SELECT DISTINCT COUNT(A.[MasterSupplierIdentificationID])
											FROM [dbo].[MasterSupplierDetail] B with(nolock)
										
											INNER JOIN [dbo].[MasterSupplierIdentification] A with(nolock) ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
											INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails lmbd with(nolock) ON lmbd.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
											INNER JOIN [dbo].MasterBBBEEDEtails mbd with(nolock) ON mbd.MasterBBBEEDetailsID = lmbd.MasterBBBEEDetailsID
                                                    AND B.[SupplierClassificationID] = 4 -- CIPC Company
                                                   
											WHERE  DATEDIFF(Day, mbd.[LastValidationDate],GETDATE()) BETWEEN 5 AND 6
												AND mbd.CertificateTypeID = 3
												---AND mbd.BBBEEStatusID = 1
												AND A.[IsActive] = 1 
												and a.SupplierStateID<>2 ) 
					

						Set @CountLessSixPercent=  ISNULL((@CountLessSix *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
						---set @CountTotalCount = @CountLessSix ;
					

				end

				Begin
						set @CountGreaterSeven =  (SELECT DISTINCT COUNT(A.[MasterSupplierIdentificationID])
												 FROM [dbo].[MasterSupplierDetail] B with(nolock)
										
												INNER JOIN [dbo].[MasterSupplierIdentification] A with(nolock) ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
												INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails lmbd with(nolock) ON lmbd.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
												INNER JOIN [dbo].MasterBBBEEDEtails mbd with(nolock) ON mbd.MasterBBBEEDetailsID = lmbd.MasterBBBEEDetailsID
                                                AND B.[SupplierClassificationID] = 4 -- CIPC Company
												WHERE  DATEDIFF(Day, mbd.[LastValidationDate],GETDATE()) BETWEEN 7 AND 13
												AND mbd.CertificateTypeID = 3
												--AND mbd.BBBEEStatusID = 1
												AND A.[IsActive] = 1 
												and a.SupplierStateID<>2 ) 
				
						Set @CountGreaterSevenPercent= ISNULL((@CountGreaterSeven *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
						--set @CountTotalCount = @CountGreaterSeven;
				end


				Begin
						set @CountEqulsGreterFourteen = (SELECT DISTINCT Count(A.[MasterSupplierIdentificationID])
									 FROM [dbo].[MasterSupplierDetail] B with(nolock)
										INNER JOIN [dbo].[MasterSupplierIdentification] A with(nolock) ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
										INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails lmbd with(nolock) ON lmbd.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
										INNER JOIN [dbo].MasterBBBEEDEtails mbd with(nolock) ON mbd.MasterBBBEEDetailsID = lmbd.MasterBBBEEDetailsID
                                        AND B.SupplierClassificationID = 4 -- CIPC Company        
										WHERE  DATEDIFF(Day, mbd.LastValidationDate ,GETDATE()) BETWEEN 14 AND 20
										AND mbd.CertificateTypeID = 3
										--AND mbd.BBBEEStatusID = 1
										AND A.IsActive = 1 
										AND A.SupplierStateID <>2 ) 
					
					    Set @CountEqulsGreterFourteenPercent=  ISNULL( (@CountEqulsGreterFourteen *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
						--set @CountTotalCount = @CountEqulsGreterFourteen ;
				end

				Begin
					set @CountEqulsGreterTwentyOne = (SELECT DISTINCT COUNT(A.[MasterSupplierIdentificationID])
									 FROM [dbo].[MasterSupplierDetail] B with(nolock)
										INNER JOIN [dbo].[MasterSupplierIdentification] A with(nolock) ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
										INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails lmbd with(nolock) ON lmbd.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
										INNER JOIN [dbo].MasterBBBEEDEtails mbd with(nolock) ON mbd.MasterBBBEEDetailsID = lmbd.MasterBBBEEDetailsID
                                        AND B.SupplierClassificationID = 4 -- CIPC Company        
										WHERE  DATEDIFF(Day, mbd.LastValidationDate ,GETDATE()) BETWEEN 21 AND 30
										AND mbd.CertificateTypeID = 3
										--AND mbd.BBBEEStatusID = 1
										AND A.IsActive = 1 
										AND A.SupplierStateID <>2 ) 

					Set @CountEqulsGreterTwentyOnePercent= isnull( (@CountEqulsGreterTwentyOne *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023
					--set @CountTotalCount = @CountEqulsGreterTwentyOne ;
				 end
	 
				Begin
					SET @CountEqulsGreterThirtyOne = (SELECT DISTINCT COUNT(A.[MasterSupplierIdentificationID])
									 FROM [dbo].[MasterSupplierDetail] B with(nolock)
										INNER JOIN [dbo].[MasterSupplierIdentification] A with(nolock) ON A.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
										INNER JOIN [dbo].LinkMasterSupplierBBBEEDetails lmbd with(nolock) ON lmbd.MasterSupplierIdentificationID = a.MasterSupplierIdentificationID
										INNER JOIN [dbo].MasterBBBEEDEtails mbd with(nolock) ON mbd.MasterBBBEEDetailsID = lmbd.MasterBBBEEDetailsID
                                        AND B.SupplierClassificationID = 4 -- CIPC Company        
										WHERE  DATEDIFF(Day, mbd.LastValidationDate ,GETDATE()) >=31
										AND mbd.CertificateTypeID = 3
										--AND mbd.BBBEEStatusID = 1
										AND A.IsActive = 1 
										AND A.SupplierStateID <>2 ) 
					
					Set @CountEqulsGreterThirtyOnePercent= isnull((@CountEqulsGreterThirtyOne *100.00)/ @ActiveRecords,0);   --- Implemeted this lines of code 03-11-2023 
					--set @CountTotalCount = @CountEqulsGreterThirtyOne;		
			END
					
				--We are passing the data from all the computed areas and variable declaration to our body this is rendered through html
				SET @body ='<html><body> 

				<p>'+ '<strong>' +'Oldest LastVerificationDate for CIPC BBBEE active suppliers:'+'</strong>'+' '+' '+ Cast(isnull(@OldestLastVerificationDateForSupplier,0) as varchar(max))  + '</p> 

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
							<tfoot><tr><th id="total" colspan="1" style="text-align: left;" >Total</th><td>'+CAST( isnull(@CountEqulsGreterThirtyOne +@CountEqulsGreterTwentyOne
							+@CountEqulsGreterFourteen+@CountGreaterSeven+@CountLessSix +@CountLessFive+ @CountTwoDays,0) as varchar(10)) 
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

				Declare @TotalAvg decimal = (SELECT AVG(Total) AS TotalAvg FROM #MyTempBbbeeTable1);
				Declare @FailedAvg decimal  = (SELECT AVG(Failed) AS FailedAvg FROM #MyTempBbbeeTable1);
				Declare @FailedPercAvg decimal(10,2) = (SELECT AVG(FailedPerc) AS FailedPercAvg FROM #MyTempBbbeeTable1);
				Declare @SuccessPercAvg decimal(10,2) = (SELECT AVG(SuccessPerc) AS SuccessPercAvg FROM #MyTempBbbeeTable1);
				Declare @SuccessAvg decimal = (SELECT AVG(Success) AS SuccessAvg FROM #MyTempBbbeeTable1);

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
				DROP TABLE #MyTempBbbeeTable1;
				DROP TABLE #tmp_Datatable1;


				DECLARE @subject nvarchar(max)
				SET @subject = 'CIPC BBBEE Daily Stats for  '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 
	 
				EXEC msdb.dbo.sp_send_dbmail 
				--   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
				@profile_name ='DBMail', 
				@recipients= @emailRecipients,
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML' ;
GO

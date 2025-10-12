USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DetailedDailyCIDBStatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:      Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description: Mphoke Mashabela Updated the this proc
 
--Udpate Date: 25-10-2023
-- Pull request failed I updated it again with this file

 
-- =================================================================================================== 
    CREATE PROCEDURE [dbo].[DetailedDailyCIDBStatsNotification]
        @email_profile_name varchar (100) = 'CSD Development Mail',
        @From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
     AS 
  
        SET NOCOUNT ON;
 
        SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
  
        declare @emailRecipients VARCHAR(500) = '';
 
        SET @emailRecipients =  
        CASE lower(@@servername)
            WHEN 'devcsdsqlv1\sql2012'  THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
            WHEN 'testcsdsqlv1\sql2012' THEN 'CSD.Test@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;CSD.Support@treasury.gov.za'
            WHEN 'uatcsdsqlv1\sql2012'  THEN 'CSD.Support@treasury.gov.za'
            WHEN 'uatcsdsqlv2\sql2012'  THEN 'CSD.Support@treasury.gov.za'
            WHEN 'prodcsdsqlv1\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'prodcsdsqlv2\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'prodcsdsqlv5' THEN 'CSD.Support@treasury.gov.za'
        END
 
    --SET @emailRecipients =  'Nokwanda.Ximba@treasury.gov.za;';
     --SET @emailRecipients =  'adolf.mapadimeng@treasury.gov.za';
 
    --------------------------------------------------------------------------
        DECLARE @xml NVARCHAR(MAX)
        DECLARE @body NVARCHAR(MAX)
        DECLARE @Stats TABLE(d VARCHAR(100), Total INT, Failed INT ,FailedPerc INT ,Success INT , SuccessPerc INT --, AvFailed INT
 
     
        )
    -- The variable declarartion the receipients end here....
 
    DECLARE @StartDate  date =  DATEADD(MONTH, -1, DATEADD(DAY, 1, EOMONTH(GETDATE())));    -- '20210101';
 
        IF OBJECT_ID('tempdb..#MyTempTable2') IS NOT NULL DROP TABLE #MyTempTable2
            Create Table #MyTempTable2 (
                    d Date null
                   ,Failed int null
                   ,FailedPerc int null
                   ,SuccessPerc int null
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
                        where r.RemoteServiceID in (9) 
                        and RequestDate >= @StartDate
                        group by r.Name,    convert(varchar, RequestDate, 23)
         
    )
 
    ---Im inserting data into a temporary table that was created #MyTempTable2 
 
       INSERT INTO #MyTempTable2 ( d , Total , Failed  ,FailedPerc  ,Success  , SuccessPerc) 
 
                select [DateTime] , [Count] as 'Total', 
                [Failed], cast(  (([Failed]* 100.00 ) /[Count] ) as decimal(10,3)) as 'Failed %', 
                [Success],cast(  (([Success]* 100.00) /[Count] ) as decimal(10,3)) as 'Success %'
    
                 from cte  
 
                    order by [DateTime] DESC 
  
                    SET @xml = CAST(( SELECT 
                    d AS 'td'
                    ,'' , Total AS 'td'
                    ,'' , Failed AS 'td'
                    ,'' , FailedPerc AS 'td'
                    ,'' , Success AS 'td'
                    ,'' , SuccessPerc AS 'td'
 
    
     --I have created a temprary table called MyTempTable2 below to temporary store the data results
    
                FROM #MyTempTable2 
 
                 order by d DESC 
                FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))
                
                ---All the variables goes here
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
 
                Declare @CountPercent Decimal(10,2);
                Declare @CountLessFivePercent Decimal(10,2); 
                Declare @CountLessSixPercent Decimal(10,2); 
                Declare @CountGreaterSevenPercent Decimal(10,2); 
                Declare @CountEqulsGreterFourteenPercent Decimal(10,2); 
                Declare @CountEqulsGreterTwentyOnePercent Decimal(10,2); 
                Declare @CountEqulsGreterThirtyOnePercent Decimal(10,2);
                Declare @CountCurrentDatePercent Decimal(10,2); ---Newly declared variable 
			
				CREATE TABLE #tmp_Datatables
					(
					LastVerificationDate Datetime,
					SupplierNumber VARCHAR(30),
					colnumber int
					)
 
					INSERT INTO #tmp_Datatables
					SELECT Top 1(A.LastVerificationDate ), A.SupplierNumber , ROW_NUMBER() OVER(ORDER BY A.LastVerificationDate ASC) as #rw
							FROM
							( select  min(ma.LastVerificationDate) LastVerificationDate, msi.SupplierNumber
									from MasterSupplierIdentification msi
									inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
								inner join LinkMasterSupplierAccreditation la on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
									inner join MasterAccreditation ma on ma.MasterAccreditationID=la.MasterAccreditationID
									where
										ma.AccreditationBodyID=2558
										AND ma.IsVerified=1
										AND msi.IsActive=1 
										Group by ma.LastVerificationDate, msi.SupplierNumber) A

				Declare @OldestLastVerificationDateForSupplier datetime = 	(SELECT LastVerificationDate FROM  #tmp_Datatables)
				Declare @SupplierWithOldeestLastVerificationSupplierNo  varchar(100) =	 (SELECT SupplierNumber FROM  #tmp_Datatables)

				DROP TAble #tmp_Datatables



                 ---Overall counts computation
                Declare @CountTotalCount int;
                
               -- Looping though all the Verified Records and Active statuses
                Declare @ActiveRecords  int = (SELECT cast(a.Count as varchar(20)) [Count]
						FROM ( select  count(msi.SupplierNumber) [Count]
						from MasterSupplierIdentification msi with(nolock)
						inner join MasterSupplierDetail msd  with(nolock)on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join LinkMasterSupplierAccreditation la with(nolock) on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join MasterAccreditation ma with(nolock) on ma.MasterAccreditationID=la.MasterAccreditationID
					    where
						
						 ma.AccreditationBodyID=2558
						and ma.IsVerified=1
						and msi.IsActive=1) 
						a)
 

                Begin
                      set @CurrentDate = (SELECT cast(a.Count as varchar(20)) [Count]
						FROM ( select  count(msi.SupplierNumber) [Count]
						from MasterSupplierIdentification msi with(nolock)
						inner join MasterSupplierDetail msd  with(nolock)on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join LinkMasterSupplierAccreditation la with(nolock) on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join MasterAccreditation ma with(nolock) on ma.MasterAccreditationID=la.MasterAccreditationID
					    where
						DATEDIFF(DAY, ma.LastVerificationDate, GETDATE()) = 0
						AND ma.AccreditationBodyID=2558
						and ma.IsVerified=1
						and msi.IsActive=1) 
						a)
						Set @CountCurrentDatePercent= ISNULL((@CurrentDate *100.00)/ @ActiveRecords,0); 
                        set @CountTotalCount = @CurrentDate ;
                end
            
                Begin
                    set @Count = (SELECT cast(a.Count as varchar(20)) [Count]
						FROM ( select  count(msi.SupplierNumber) [Count]
						from MasterSupplierIdentification msi with(nolock)
						inner join MasterSupplierDetail msd  with(nolock)on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join LinkMasterSupplierAccreditation la with(nolock) on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join MasterAccreditation ma with(nolock) on ma.MasterAccreditationID=la.MasterAccreditationID
					    where
						DATEDIFF(DAY, ma.LastVerificationDate, GETDATE()) between 1 and 2
						AND ma.AccreditationBodyID=2558
						and ma.IsVerified=1
						and msi.IsActive=1 ) 
						a)

						--Set @CountCurrentDatePercent= ISNULL((@Count *100.00)/ @ActiveRecords,0); 
                        set @CountPercent= ISNULL((@Count *100.00)/ @ActiveRecords,0); 
                        set @CountTotalCount = @Count ;
                end
    
                Begin
                     set @CountLessFive  = (SELECT cast(a.Count as varchar(20)) [Count]
						FROM ( select  count(msi.SupplierNumber) [Count]
						from MasterSupplierIdentification msi with(nolock)
						inner join MasterSupplierDetail msd  with(nolock)on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join LinkMasterSupplierAccreditation la with(nolock) on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join MasterAccreditation ma with(nolock) on ma.MasterAccreditationID=la.MasterAccreditationID
					    where
						DATEDIFF(DAY, ma.LastVerificationDate, GETDATE()) between 3 and 4
						AND ma.AccreditationBodyID=2558
						and ma.IsVerified=1
						and msi.IsActive=1 ) 
						a)
						--Set @CountCurrentDatePercent= ISNULL((@CountLessFive; *100.00)/ @ActiveRecords,0)
                        set @CountLessFivePercent= ISNULL((@CountLessFive *100.00)/ @ActiveRecords,0);
                        set @CountTotalCount = @CountLessFive ;
 
                end
 
                Begin
                    set @CountLessSix = (SELECT cast(a.Count as varchar(20)) [Count]
						FROM ( select  count(msi.SupplierNumber) [Count]
						from MasterSupplierIdentification msi with(nolock)
						inner join MasterSupplierDetail msd  with(nolock)on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join LinkMasterSupplierAccreditation la with(nolock) on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join MasterAccreditation ma with(nolock) on ma.MasterAccreditationID=la.MasterAccreditationID
					    where
						DATEDIFF(DAY, ma.LastVerificationDate, GETDATE()) between 5 and 6
						AND ma.AccreditationBodyID=2558
						and ma.IsVerified=1
						and msi.IsActive=1 ) 
						a)
						
                    set @CountLessSixPercent= ISNULL((@CountLessSix *100.00)/ @ActiveRecords,0) ;
                    set @CountTotalCount = @CountLessSix ;
                end
 
 
                Begin
                    set @CountGreaterSeven = (SELECT cast(a.Count as varchar(20)) [Count]
						FROM ( select  count(msi.SupplierNumber) [Count]
						from MasterSupplierIdentification msi with(nolock)
						inner join MasterSupplierDetail msd  with(nolock)on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join LinkMasterSupplierAccreditation la with(nolock) on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join MasterAccreditation ma with(nolock) on ma.MasterAccreditationID=la.MasterAccreditationID
					    where
						DATEDIFF(DAY, ma.LastVerificationDate, GETDATE()) between 7 and 13
						AND ma.AccreditationBodyID=2558
						and ma.IsVerified=1
						and msi.IsActive=1 ) 
						a)
						
                        set @CountGreaterSevenPercent= ISNULL((@CountGreaterSeven *100.00)/ @ActiveRecords,0) ;
                        set @CountTotalCount = @CountGreaterSeven;
                end
 
 
                Begin
                    set @CountEqulsGreterFourteen = (SELECT cast(a.Count as varchar(20)) [Count]
						FROM ( select  count(msi.SupplierNumber) [Count]
						from MasterSupplierIdentification msi with(nolock)
						inner join MasterSupplierDetail msd  with(nolock)on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join LinkMasterSupplierAccreditation la with(nolock) on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join MasterAccreditation ma with(nolock) on ma.MasterAccreditationID=la.MasterAccreditationID
					    where
						DATEDIFF(DAY, ma.LastVerificationDate, GETDATE()) between 14 and 20
						AND ma.AccreditationBodyID=2558
						and ma.IsVerified=1
						and msi.IsActive=1 ) 
						a)
					
                    set @CountEqulsGreterFourteenPercent= ISNULL((@CountEqulsGreterFourteen *100.00)/ @ActiveRecords,0);
                    set @CountTotalCount = @CountEqulsGreterFourteen ;
                end
 
                Begin
                        set @CountEqulsGreterTwentyOne = (SELECT cast(a.Count as varchar(20)) [Count]
						FROM ( select  count(msi.SupplierNumber) [Count]
						from MasterSupplierIdentification msi with(nolock)
						inner join MasterSupplierDetail msd  with(nolock)on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join LinkMasterSupplierAccreditation la with(nolock) on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join MasterAccreditation ma with(nolock) on ma.MasterAccreditationID=la.MasterAccreditationID
					    where
						DATEDIFF(DAY, ma.LastVerificationDate, GETDATE())  between 21 and 30
						AND ma.AccreditationBodyID=2558
						and ma.IsVerified=1
						and msi.IsActive=1 ) 
						a)
					
                        set @CountEqulsGreterTwentyOnePercent= ISNULL((@CountEqulsGreterTwentyOne *100.00)/ @ActiveRecords,0) ;
                        set @CountTotalCount = @CountEqulsGreterTwentyOne ;
 
                 end
     
                Begin



                    set @CountEqulsGreterThirtyOne = (SELECT cast(a.Count as varchar(20)) [Count]
					FROM
						( select  count(msi.SupplierNumber) [Count]
						from MasterSupplierIdentification msi with(nolock)
						inner join MasterSupplierDetail msd  with(nolock)on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join LinkMasterSupplierAccreditation la with(nolock) on la.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
						inner join MasterAccreditation ma with(nolock) on ma.MasterAccreditationID=la.MasterAccreditationID
					    where
						DATEDIFF(DAY, ma.LastVerificationDate, GETDATE()) >= 31
						AND ma.AccreditationBodyID=2558
						and ma.IsVerified=1
						and msi.IsActive=1 ) a)
						
                         set @CountEqulsGreterThirtyOnePercent= ISNULL((@CountEqulsGreterThirtyOne *100.00)/ @ActiveRecords,0); ;
                         set @CountTotalCount = @CountEqulsGreterThirtyOne ;
                    end
                    
                ---end of the all variables 
 
                SET @body ='<html><body> 
 
                <p>'+ '<strong>' +'Oldest LastVerificationDate for CIDB accredited active suppliers:'+'</strong>'+' '+' '+ Cast(isnull(@OldestLastVerificationDateForSupplier,0) as varchar(max))  + '</p> 
 
                <p>'+'<strong>' +'Supplier with oldest lastVerification date:'+'</strong>'+' '+' ' +Cast(isnull(@SupplierWithOldeestLastVerificationSupplierNo,0) as varchar(max))+ ' </p>
 
                <br>
                    <p>
                        <table border = 1> 
        
                        <tr>
                        <th>'+ 'Age analysis of '+' '+ ' '+Cast(isnull(@ActiveRecords,0) as varchar(10))+' '+' ' +''+'active record(s)'+'</th>
                        <th> Count</th>
                        <th> Percentage</th>
                        </tr>
 
                        <tr>
                        <td>Last Verification(Current Date)</td>
                        <td>'+CAST( isnull(@CurrentDate,0) as varchar(10)) +'</td>
                        <td>' +CAST( isnull(@CountCurrentDatePercent,0) as varchar(10)) + '%'+ '</td>
                        </tr>
 
                        <tr>
                        <td>Last Verification 1 - 2 days</td>
                        <td>'+CAST( isnull(@Count,0) as varchar(10)) +'</td>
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
    
                    </tr>   '
 
             --Here Im selecting all the data from the TempTable and ,computing the avarages respectively
 
                Declare @TotalAvg decimal = (SELECT AVG(Total) AS TotalAvg FROM #MyTempTable2);
                Declare @FailedAvg decimal = (SELECT AVG(Failed) AS FailedAvg FROM #MyTempTable2);
                Declare @FailedPercAvg decimal = (SELECT AVG(FailedPerc) AS FailedPercAvg FROM #MyTempTable2);
                Declare @SuccessPercAvg decimal = (SELECT AVG(SuccessPerc) AS SuccessPercAvg FROM #MyTempTable2);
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
 
         --SELECT * FROM MasterAccreditation WHERE  LastVerificationDate BY LastVerificationDate ASC LIMIT 1
 
         --select * from RemoteService
         
 --------------------------------------------------------------------------
 
 
    DECLARE @subject nvarchar(max)
    SET @subject = 'CIDB Daily Stats for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') --I have edited this part on 02-11-2023
     
    EXEC msdb.dbo.sp_send_dbmail 
    --   @from_address = 'CSD Team<csd.support@treasury.gov.za>',
    @profile_name ='DBMail', 
    @recipients= @emailRecipients,
    @subject = @subject,
    @body = @body,
    @body_format = 'HTML' ;
GO

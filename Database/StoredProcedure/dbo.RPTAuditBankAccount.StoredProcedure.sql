USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditBankAccount]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditBankAccount]

@SupplierNumber varchar (11)
,@StartDate DATETIME = NULL
,@EndDate DATETIME  = NULL

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		IF OBJECT_ID('tempdb..#BankAccount') IS NOT NULL
			DROP TABLE #BankAccount;

		-- Get Data --
select top 50000
		'Bank Account' as Section,
       SB.BatchDate ,
       CASE WHEN SB.UploadDownload ='UPLOAD' then 'Sent for verification'
			WHEN SB.UploadDownload ='DOWNLOAD' then 'Received from verification'
			END AS UploadDownload ,

       LR.RecordData.value('(/SupplierSafetyNetBatchResponseData//LastNameLegalName/node())[1]', 'nvarchar(max)') AS LastNameLegalName,
       LR.RecordData.value('(/SupplierSafetyNetBatchResponseData//AccountNumber/node())[1]', 'nvarchar(max)') AS AccountNumber,
      
	   CASE WHEN LR.RecordData.value('(/DownloadBatchRecords//Verified/node())[1]', 'nvarchar(max)')= 'true' THEN 'Succeeded' 
			WHEN LR.RecordData.value('(/DownloadBatchRecords//Verified/node())[1]', 'nvarchar(max)')= 'false' THEN 'Failed'
			END AS Verified

	INTO #BankAccount  
FROM
       SafetyNetLogBatch SB WITH(NOLOCK) 
       INNER JOIN SafetyNetLogBatchRecords LR WITH(NOLOCK) 
              ON LR.LogID = SB.LogID
WHERE
       (LR.RecordData.value('(/SupplierSafetyNetBatchResponseData//SupplierNumber/node())[1]', 'nvarchar(max)') = @SupplierNumber
       OR
       LR.RecordData.value('(/DownloadBatchRecords//SupplierNumber/node())[1]', 'nvarchar(max)') = @SupplierNumber)
ORDER BY
       BatchDate desc




	select TOP 30 Section,CONVERT(VARCHAR,BatchDate,113) AS BatchDate,UploadDownload, 
	LastNameLegalName,replicate('*',len(AccountNumber)-4)+right(AccountNumber,4) as AccountNumber ,Verified
	from #BankAccount
	ORDER BY
       CONVERT(VARCHAR,BatchDate,121) DESC


		-- Drop temp Tables --
		IF OBJECT_ID('tempdb..#BankAccount') IS NOT NULL
			DROP TABLE #BankAccount;


 END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DailySetMUNSUPBankAccountVerified]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[DailySetMUNSUPBankAccountVerified]
	@email_profile_name varchar (100) = 'DBMail',
	@From_email_address  varchar (100) = 'CSD Info <csd.info@csd.gov.za >'
AS 

BEGIN
SET NOCOUNT ON;

		DECLARE @xml NVARCHAR(MAX) 
		DECLARE @body NVARCHAR(MAX)
		DECLARE @ContentsEmail NVARCHAR(MAX)

  
		declare @emailRecipients VARCHAR(500) = 'adolf.mapadimeng@treasury.gov.za;';

		SET @emailRecipients =  
		CASE lower(@@servername)
			WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
			WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za;CSD.Support@treasury.gov.za'
			WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
			WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
		END


		

		DECLARE @RESULTS NVARCHAR(MAX)

		SET @RESULTS = CAST(( SELECT ms.SupplierNumber as 'td'
			   ,'' , gv.[Name] as 'td'
			   ,'' , b.MasterBankAccountID as 'td'
			   ,'' , b.BankName as 'td'	   
		FROM [dbo].[MasterBankAccount] b WITH (NOLOCK)
			INNER JOIN LinkMasterBankAccount lb WITH (NOLOCK) ON b.MasterBankAccountID = lb.MasterBankAccountID
			INNER JOIN MasterSupplierIdentification ms WITH (NOLOCK) ON ms.MasterSupplierIdentificationID = lb.MasterSupplierIdentificationID
			INNER JOIN MasterSupplierDetail msd WITH (NOLOCK) ON msd.MasterSupplierIdentificationID = ms.MasterSupplierIdentificationID
			INNER JOIN MDGovernmentType gv WITH (NOLOCK) ON gv.GovernmentTypeID = msd.GovernmentTypeID
		WHERE 
		--Goverment Entity
		MSD.SupplierClassificationID = 6
		--Is Prefered Account
		AND IsPreferredAccount = 1 
		--Is import
		AND IsSIImport = 1 
		--Verification Succeeded, pending acknowledgement
		AND BankVerificationStatusID = 9
		--Verification Succeeded, pending acknowledgement
		AND (msd.GovernmentTypeID IS NOT NULL OR msd.GovernmentTypeID <> '')
		-- And Supplier must be active
		AND ms.IsActive = 1 AND LEN(msd.OoSIDNumber) > 0
		FOR XML PATH('tr'), ELEMENTS) AS NVARCHAR(MAX))
			   		 
		SET @ContentsEmail =  
			'<table border=1>  
			<tr> 
			<th>Supplier Number</th> 
			<th>Goverment Breakdown</th>
			<th>MasterBankAccountID</th> 
			<th>Bank Name</th>
			</tr>
			'    
		SET @ContentsEmail = @ContentsEmail + @Results +'</table> '	


		---Update the SI Table 
		SELECT 
				ROW_NUMBER() OVER(ORDER BY ms.MasterSupplierIdentificationID) as rowNumber
				,ms.MasterSupplierIdentificationID AS ID
				,ms.SupplierNumber
				,BankVerificationStatusID
				,B.MasterBankAccountID
		INTO #MDBankingFix
		FROM [dbo].[MasterBankAccount]  b WITH (NOLOCK)
			INNER JOIN LinkMasterBankAccount lb WITH (NOLOCK) ON b.MasterBankAccountID = lb.MasterBankAccountID
			INNER JOIN MasterSupplierIdentification ms WITH (NOLOCK) ON ms.MasterSupplierIdentificationID = lb.MasterSupplierIdentificationID
			INNER JOIN MasterSupplierDetail msd WITH (NOLOCK) ON msd.MasterSupplierIdentificationID = ms.MasterSupplierIdentificationID
			INNER JOIN MDGovernmentType gv WITH (NOLOCK) ON gv.GovernmentTypeID = msd.GovernmentTypeID
		WHERE 
		--Goverment Entity
		MSD.SupplierClassificationID = 6
		--Is Prefered Account
		AND IsPreferredAccount = 1 
		----Is import
		AND IsSIImport = 1 
		--Verification Succeeded, pending acknowledgement
		AND BankVerificationStatusID = 9
		--Verification Succeeded, pending acknowledgement
		AND (msd.GovernmentTypeID IS NOT NULL OR msd.GovernmentTypeID <> '')
		-- And Supplier must be active
		AND ms.IsActive = 1 AND LEN(msd.OoSIDNumber) > 0

		DECLARE @CountRecords INT = (SELECT COUNT(*) FROM #MDBankingFix);
		
	    DECLARE  @indexMD int = 0, @maxMD int
		SET  @maxMD = (select max(rowNumber) from #MDBankingFix)

		WHILE (@indexMD < @maxMD)
				BEGIN
						SET @indexMD = @indexMD + 1
						
						UPDATE MasterSupplierIdentification SET EditDate = GETDATE() , EditUserID = (SELECT TOP 1 
																													UserID FROM ContactDetails WHERE EMAIL = 'csd.datafix@treasury.gov.za')
						WHERE MasterSupplierIdentificationID =  (SELECT TOP 1 ID  FROM #MDBankingFix WHERE rowNumber = @indexMD)


						UPDATE [dbo].[MasterBankAccount]  SET BankVerificationStatusID = (SELECT  TOP 1 
																						BankVerificationStatusID FROM MDBankVerificationStatus WHERE EventCode ='STATUS_VERIFIED'),
																						EditDate = GETDATE() , EditUserID = (SELECT TOP 1 
																													UserID FROM ContactDetails WHERE EMAIL = 'csd.datafix@treasury.gov.za')
						WHERE MasterBankAccountID =  (SELECT TOP 1 MasterBankAccountID  FROM #MDBankingFix WHERE rowNumber = @indexMD)
			   END 
 
 
		DECLARE @bodyMsg nvarchar(max)
		DECLARE @subject nvarchar(max)
		DECLARE @tableHTML nvarchar(max)

		IF @CountRecords > 0 		
		  BEGIN  
		         SET @subject = 'DF 6419 Set MUNSUP bank status to verified - ' +  ltrim(str(@CountRecords)) + ' accounts on ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') 
 
				EXEC msdb.dbo.sp_send_dbmail 			
				@profile_name ='DBMail', 
				@recipients= @emailRecipients,		 
				@subject = @subject,
				@body = @ContentsEmail,
				@body_format = 'HTML'
		END 


END
GO

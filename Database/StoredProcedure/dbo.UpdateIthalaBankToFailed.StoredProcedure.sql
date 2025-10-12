USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateIthalaBankToFailed]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[UpdateIthalaBankToFailed]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS

    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	declare @emailRecipients VARCHAR(500) 

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za;'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END

		--set @emailRecipients = 'mbofholowo.siala@treasury.gov.za';

		IF OBJECT_ID('tempdb..#AffectedBankAccounts') IS NOT NULL DROP TABLE #AffectedBankAccounts

		BEGIN TRY
		BEGIN TRANsaction xx

	---Magic Happens Here
			--- Create a table to store the reference of affected bank accounts
		CREATE TABLE #AffectedBankAccounts (
			SupplierNumber NVARCHAR(255),
			MasterBankAccountID INT,
			BankName NVARCHAR(255),
			CurrentBankVerificationStatusID INT,
			CreatedDate DATETIME
		);

		---Insert the bank accounts into the reference table
		INSERT INTO #AffectedBankAccounts (SupplierNumber,MasterBankAccountID, BankName, CurrentBankVerificationStatusID, CreatedDate)
		SELECT 
			msi.SupplierNumber,
			mba.MasterBankAccountID,
			mba.BankName,
			mba.BankVerificationStatusID,
			mba.CreatedDate
		FROM MasterBankAccount mba
		INNER JOIN LinkMasterBankAccount lmba with(nolock) on lmba.MasterBankAccountID = mba.MasterBankAccountID
		INNER JOIN MasterSupplierIdentification msi with(nolock) on msi.MasterSupplierIdentificationID = lmba.MasterSupplierIdentificationID
		WHERE mba.BankName = 'ITHALA BANK (ABSA)'
		  AND mba.BankVerificationStatusID IN ( 1,5); -- id 5 is up for discussion;

		--Update MasterBankAccount to Verification Failed
		UPDATE MasterBankAccount
		SET BankVerificationStatusID = 2 ,EditDate = GETDATE(), EditUserID = 731243
		where MasterBankAccountID in (SELECT MasterBankAccountID FROM #AffectedBankAccounts)


		--Insert responses into MasterBankAccountVerificationResponse
		INSERT INTO MasterBankAccountVerificationResponse (
			MasterBankAccountID,
			BankVerificationResponseID,
			ResponseDate
		)
		SELECT
		MasterBankAccountID,
		17 AS BankVerificationResponseID, ---Bank did not respond - Supplier to contact the bank
		GETDATE() AS ResponseDate
		FROM #AffectedBankAccounts


			  	DECLARE @bodyMsg nvarchar(max)
				DECLARE @subject nvarchar(max)
				DECLARE @tableHTML nvarchar(max)

			-- Stop processing if no records affected
				DECLARE @CountRec INT
				SELECT @CountRec=COUNT(distinct SupplierNumber) FROM #AffectedBankAccounts

			IF @CountRec > 0 
				BEGIN

				---Setup HMTL -- Variables for the email body
				DECLARE @body NVARCHAR(MAX), @columnXml NVARCHAR(MAX)
				DECLARE @batchStart INT = 1, @batchEnd INT = 1000
				DECLARE @totalBatches INT = CEILING(@CountRec * 1.0 / 1000)
    
				-- Initialize the HTML body
				SET @body = '<html><body><H3>Ithala bank accounts with "Verification Required" status set to "Verification Failed"</H3>
							 <table border=1>
							 <tr>'
    
				-- Loop through batches
				WHILE @batchStart <= @CountRec
				BEGIN
					-- Generate XML for the current batch
					SET @columnXml = CAST((
						SELECT DISTINCT t.SupplierNumber AS 'td'
						FROM (
							SELECT SupplierNumber, ROW_NUMBER() OVER (ORDER BY SupplierNumber) AS RowNum
							FROM #AffectedBankAccounts
						) t
						WHERE t.RowNum BETWEEN @batchStart AND @batchEnd
						FOR XML PATH('tr'), ELEMENTS
					) AS NVARCHAR(MAX))

					-- Append the current batch as a column
					SET @body = @body + '<th>Supplier Numbers (' + CAST(@batchStart AS NVARCHAR) + ' - ' + CAST(@batchEnd AS NVARCHAR) + ')</th>'
					SET @body = @body + '<td><table border=1>' + ISNULL(@columnXml, '') + '</table></td>'

					-- Increment batch range
					SET @batchStart = @batchStart + 1000
					SET @batchEnd = @batchEnd + 1000
				END

				-- Close the HTML structure
				SET @body = @body + '</tr></table></body></html>'


			-- SETUP MAIL
				SET @subject = 'DF 21345 Failed Ithala Bank Accounts for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + ' Total : ' + CAST(@CountRec AS nvarchar(50))

			-- SEND MAIL
				EXEC msdb.dbo.sp_send_dbmail 
				@profile_name ='DBMail',
				@recipients= @emailRecipients,
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML' ;
			END
		ELSE
			BEGIN

				SET @body ='<html><body> <H2>  No update required for Ithala bank accounts </H2></body></html>'

			-- SETUP MAIL
				SET @subject = 'DF 21345 Failed Ithala Bank Accounts for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + ' Total : ' + CAST(@CountRec AS nvarchar(50))

			-- SEND MAIL
				EXEC msdb.dbo.sp_send_dbmail 
				@profile_name ='DBMail',
				@recipients= @emailRecipients,
				@subject = @subject,
				@body = @body,
				@body_format = 'HTML' ;

			END



		COMMIT transaction xx
		END TRY
		BEGIN CATCH
			print ERROR_NUMBER()-- AS ErrorNumber; 
			print ERROR_MESSAGE()--;
			ROLLBACK
		END CATCH

		TheEndOfTheScript:

		DROP TABLE #AffectedBankAccounts
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateHaveBankAccountTo1]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Siala Mbofholowo
-- Create date: 2023-11-00
-- Description:	Update HaveBankAccount to 1

-- Author:		Ntokozo Ngwenya
-- Create date: 2024-01-23
-- Description:	Update HaveBankAccount to 1
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[UpdateHaveBankAccountTo1]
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


		IF OBJECT_ID('tempdb..#TEMPHAVEBACKACCOUNT') IS NOT NULL DROP TABLE #TEMPHAVEBACKACCOUNT

		BEGIN TRY
		BEGIN TRANsaction xx

		SELECT DISTINCT MSI.SupplierNumber 
			INTO #TEMPHAVEBACKACCOUNT
			FROM MasterBankAccount mba WITH(NOLOCK)
			INNER JOIN LinkMasterBankAccount lmba WITH(NOLOCK) ON lmba.MasterBankAccountID = mba.MasterBankAccountID
			INNER JOIN MasterSupplierIdentification msi WITH(NOLOCK) ON msi.MasterSupplierIdentificationID = lmba.MasterSupplierIdentificationID
			--where msi.SupplierNumber = 'MAAA1372818'
			WHERE mba.IsActive = 1 
			AND msi.HaveBankAccount = 0 
			AND msi.IsActive = 1 
			AND mba.BankVerificationStatusID = 4


			--SELECT * FROM #TEMPHAVEBACKACCOUNT

		-- Update the MasterSupplier Table,
			UPDATE MasterSupplierIdentification 
			SET EditDate = GETDATE(), EditUserID = 731243, HaveBankAccount = 1
			WHERE EXISTS 
			( SELECT SupplierNumber FROM #TEMPHAVEBACKACCOUNT
			  WHERE #TEMPHAVEBACKACCOUNT.SupplierNumber = MasterSupplierIdentification.SupplierNumber )

			  	DECLARE @bodyMsg nvarchar(max)
				DECLARE @subject nvarchar(max)
				DECLARE @tableHTML nvarchar(max)

			-- Stop processing if no records affected
				DECLARE @CountRec INT
				SELECT @CountRec=COUNT(*) FROM #TEMPHAVEBACKACCOUNT
			IF @CountRec >0 
				BEGIN

			---Setup HMTL
				DECLARE @xml NVARCHAR(MAX)
				DECLARE @body NVARCHAR(MAX)

			--- Populate the xml column with data
				SET @xml = CAST(( SELECT t.SupplierNumber AS 'td'				 
				FROM  #TEMPHAVEBACKACCOUNT t ORDER BY SupplierNumber 
				FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

			-- -Generate email body
				SET @body ='<html><body><H3>Supplier Updated: HaveBankAccount Set To One (1)</H3>
				<table border = 1>
				<tr><th> SupplierNumber </th></tr>'    
				SET @body = @body + @xml +'</table></body></html>'


			-- SETUP MAIL
				SET @subject = 'DF 9652 Set HaveBankAccount for   ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + ' Total : ' + CAST(@CountRec AS nvarchar(50))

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

				SET @body ='<html><body><H2>Supplier Updated: HaveBankAccount Set To One (1)</H2> <br/><br/> <H2> No record found.</H2></body></html>'

			-- SETUP MAIL
				SET @subject = 'DF 9652 Set HaveBankAccount for   ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + ' Total : ' + CAST(@CountRec AS nvarchar(50))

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

		DROP TABLE #TEMPHAVEBACKACCOUNT
GO

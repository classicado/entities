USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateNoPrefereContact]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Siala Mbofholowo
-- Create date: 2023-11-00
-- Description:	Update Have PrefferedAddress to 1

-- Author      : Ntokozo Ngwenya
-- Updated date: 2024-01-16
-- Description : Update Have PrefferedAddress to 1
-- EXEC UpdateNoPrefereContact 'CSD Development Mail', 'CSD Info <csd.info@csd.gov.za>'
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[UpdateNoPrefereContact]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS

BEGIN

    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	DECLARE @emailRecipients VARCHAR(500) ;
	DECLARE @subject nvarchar(max);
	 
	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za; adolf.mapadimeng@treasury.gov.za; ntokozo.ngwenya@treasury.gov.za ;'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za; adolf.mapadimeng@treasury.gov.za; CSD.Support@treasury.gov.za ;'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END

	BEGIN TRY
		BEGIN TRANsaction xx

	----Populate the list with no preferred contact
		SELECT DISTINCT msi.MasterSupplierIdentificationID, msi.SupplierNumber, contact.MasterContactID
		INTO #NOPREFERRED
		FROM MasterSupplierIdentification msi WITH(NOLOCK)
		inner join MasterSupplierDetail msd WITH(NOLOCK) on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID 
		OUTER APPLY
			(SELECT	TOP 1 mc.* FROM LinkMasterSupplierContact lc WITH(NOLOCK)
					INNER JOIN MasterContact mc WITH(NOLOCK) on mc.MasterContactID=lc.MasterContactID
				WHERE mc.IsPreferred=1 and lc.MasterSupplierID=msi.MasterSupplierIdentificationID  ) contact
		WHERE contact.MasterContactID is null and msi.IsActive=1 --and msi.HaveBankAccount=1 --and msi.SupplierStateID<>2
		ORDER BY msi.MasterSupplierIdentificationID
 
   -----Get List of suppliers with contact details and no preferred contact------------ 
		SELECT  MC.MasterContactID,MSI.MasterSupplierIdentificationID, msi.SupplierNumber
		INTO #SETPREFERRED
		FROM LinkMasterSupplierContact LC WITH(NOLOCK)
			INNER JOIN MasterContact MC WITH(NOLOCK) ON MC.MasterContactID = LC.MasterContactID
			INNER JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON MSI.MasterSupplierIdentificationID = LC.MasterSupplierID
		WHERE MSI.MasterSupplierIdentificationID  IN (SELECT MasterSupplierIdentificationID FROM #NOPREFERRED)
		ORDER BY MSI.MasterSupplierIdentificationID ASC
 
-------Update mastercontact 
		UPDATE MasterContact SET IsPreferred = 1, EditDate = GETDATE(), EditUserID = 731243
		WHERE MasterContactID IN (select MasterContactID from #SETPREFERRED)
 
		UPDATE MasterSupplierIdentification SET EditDate = GETDATE(), EditUserID = 731243
		WHERE MasterSupplierIdentificationID in (SELECT MasterSupplierIdentificationID FROM #SETPREFERRED)
 
  IF EXISTS (SELECT 1 FROM #SETPREFERRED )
	   BEGIN
		DECLARE @CountRec INT = (SELECT COUNT(*) FROM #SETPREFERRED)
		IF @CountRec=0 GOTO TheEndOfTheScript;

	---Setup HMTL
		DECLARE @xml NVARCHAR(MAX);
		DECLARE @body NVARCHAR(MAX);

		SET @xml = CAST(( SELECT SupplierNumber AS 'td'
						 
		FROM  #SETPREFERRED  ORDER BY SupplierNumber 
		FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

		SET @body ='<html><body><H3>The following active suppliers had no preferred contact:</H3>
		<table border = 1> 
		<tr><th> SupplierNumber </th></tr>'    
		SET @body = @body + @xml +'</table></body></html>'


	-- SETUP MAIL
		DECLARE @bodyMsg nvarchar(max);
		
		DECLARE @tableHTML nvarchar(max);
		SET @subject = 'DF 10433 Set Bid Office as Preferred contact.   ' + CONVERT(VARCHAR(50),FORMAT (GETDATE(), 'dd MMM yyyy')) + '  Total:    ' + CONVERT(VARCHAR(50), @CountRec) 
		BEGIN
		-- SEND MAIL
			EXEC msdb.dbo.sp_send_dbmail 
			@profile_name ='DBMail',
			@recipients=@emailRecipients,
			@subject = @subject,
			@body = @body,
			@body_format = 'HTML' ;
		END
	END
	ELSE
	 BEGIN
		SET @body ='<html><body><H2> No preferred contact Needed to be fixed Found... </H2></body></html>'
		SET @subject = 'DF 10433 Set Bid Office as Preferred contact.   ' + CONVERT(VARCHAR(50),FORMAT (GETDATE(), 'dd MMM yyyy')) + '  Total:    ' + CONVERT(VARCHAR(50), @CountRec) 
		BEGIN
		-- SEND MAIL
			EXEC msdb.dbo.sp_send_dbmail 
			@profile_name ='DBMail',
			@recipients=@emailRecipients,
			@subject = @subject,
			@body = @body,
			@body_format = 'HTML' ;
		END
	 END

				
		DROP TABLE #NOPREFERRED
		DROP TABLE #SETPREFERRED
	COMMIT transaction xx
	END TRY
	BEGIN CATCH
		print ERROR_NUMBER()-- AS ErrorNumber; 
		print ERROR_MESSAGE()--;
		ROLLBACK
	END CATCH

	TheEndOfTheScript:


END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[InactivateDuplicateContacts]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[InactivateDuplicateContacts]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS

BEGIN

    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	declare @emailRecipients VARCHAR(500) ;

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END


	---Duplicate Contacts DataFix
IF OBJECT_ID('tempdb..#DuplicateContacts') IS NOT NULL DROP TABLE #DuplicateContacts

BEGIN TRY
BEGIN TRANsaction xx


		---Get Suppliers with duplicate contacts. (Supplier,	  
		SELECT
				lc.MasterContactID,
				msi.SupplierNumber,
				mc.SAIDNumber,
				ROW_NUMBER() OVER (PARTITION BY msi.SupplierNumber, mc.SAIDNumber
								   ORDER BY CASE WHEN mc.IsPreferred = 1 THEN 0 ELSE 1 END) AS RowNum
				INTO #DuplicateContacts
			FROM
				MasterSupplierIdentification msi WITH (NOLOCK)
				INNER JOIN MasterSupplierDetail msd WITH (NOLOCK)
					ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
				INNER JOIN LinkMasterSupplierContact lc WITH (NOLOCK)
					ON lc.MasterSupplierID = msi.MasterSupplierIdentificationID
				INNER JOIN MasterContact mc WITH (NOLOCK)
					ON mc.MasterContactID = lc.MasterContactID
		WHERE MSI.IsActive = 1 AND MC.IDTypeID = 1 AND MC.Isactive = 1
			GROUP BY
				lc.MasterContactID,
				msi.SupplierNumber,
				mc.SAIDNumber,
				mc.IsPreferred

		---Update Mastercontact where there's a duplicate set it into inactive
		update mc
		set EditDate = GETDATE(), EditUserID = 731243, IsActive = 0
		from MasterContact mc
		join #DuplicateContacts dc on dc.MasterContactID = mc.MasterContactID
		where RowNum > 1

		---Update SI Edit date and userid
		update msi
		set EditDate = GETDATE(), EditUserID = 731243
		from MasterSupplierIdentification msi
		join #DuplicateContacts ds on ds.SupplierNumber = msi.SupplierNumber
		where RowNum > 1	


	DECLARE @CountRec INT = (SELECT COUNT(*) FROM #DuplicateContacts WHERE ROWNUM > 1)


IF @CountRec > 1
	   BEGIN

	---Setup HMTL

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)

	SET @xml = CAST(( 
	SELECT t.SupplierNumber AS 'td',
	'',
	t.SAIDNumber as 'td'
						 
	FROM  #DuplicateContacts t WHERE t.rownum > 1 ORDER BY SupplierNumber 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

	SET @body ='<html><body><H3>Supplier Updated: Inactivate Duplicate Contacts</H3>
	<table border = 1> 
	<tr>
	<th> SupplierNumber </th>
	<th> ID Number </th>
	</tr>'    
 
	SET @body = @body + @xml +'</table></body></html>'


	-- SETUP MAIL

	DECLARE @bodyMsg nvarchar(max)
		DECLARE @subject nvarchar(max)
		DECLARE @tableHTML nvarchar(max)

		SET @subject = 'DF 16853 Inactivate Duplicate Contacts for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + '  Total : ' + CAST(@CountRec AS nvarchar(50))

	-- SEND MAIL

		EXEC msdb.dbo.sp_send_dbmail 
			@profile_name ='DBMail',
			@recipients=@emailRecipients,
			@subject = @subject,
			@body = @body,
			@body_format = 'HTML' ;
 END
 ELSE
	BEGIN
		SET @body ='<html><body><H2> No Duplicates Contacts Found </H2></body></html>'

		SET @subject = 'DF 16853 Inactivate Duplicate Contacts for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + '  Total : ' + CAST(@CountRec AS nvarchar(50)) 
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

	COMMIT transaction xx
	END TRY
	BEGIN CATCH
		print ERROR_NUMBER()-- AS ErrorNumber; 
		print ERROR_MESSAGE()--;
		ROLLBACK
	END CATCH

	DROP TABLE #DuplicateContacts


END
GO

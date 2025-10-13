USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RemoveDuplicateAccreditation]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[RemoveDuplicateAccreditation]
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
IF OBJECT_ID('tempdb..#DuplicateRecords') IS NOT NULL DROP TABLE #DuplicateRecords

BEGIN TRY
BEGIN TRANsaction xx


		---Get Suppliers with duplicate contacts. (Supplier,	  

			SELECT
				l.MasterAccreditationID,
				l.MasterSupplierIdentificationID,
			msi.suppliernumber,
			ma.AccreditationNumber ,
				ROW_NUMBER() OVER (
					PARTITION BY msi.SupplierNumber, ma.AccreditationNumber,b.Name, cast ( ma.CreatedDate as date ) , cast ( ma.ExpiryDate as date )  ,ma.IsActive
					order by cast ( ma.CreatedDate as date )
				) AS RowNum
				into #DuplicateRecords
			FROM LinkMasterSupplierAccreditation l
			INNER JOIN MasterAccreditation ma ON ma.MasterAccreditationID = l.MasterAccreditationID
		  INNER JOIN MDAccreditationBody b on b.AccreditationBodyID = ma.AccreditationBodyID
			INNER JOIN MasterSupplierIdentification msi ON msi.MasterSupplierIdentificationID = l.MasterSupplierIdentificationID
			WHERE MSI.IsActive = 1 AND MA.IsActive = 1

		DELETE FROM LinkMasterSupplierAccreditation
		WHERE EXISTS (
			SELECT 1
			FROM #DuplicateRecords d
			WHERE
				d.MasterAccreditationID = LinkMasterSupplierAccreditation.MasterAccreditationID
				AND d.MasterSupplierIdentificationID = LinkMasterSupplierAccreditation.MasterSupplierIdentificationID
				AND d.RowNum > 1
		);




		---Update SI Edit date and userid
		update msi
		set EditDate = GETDATE(), EditUserID = 731243
		from MasterSupplierIdentification msi
		join #DuplicateRecords ds on ds.SupplierNumber = msi.SupplierNumber
		where RowNum > 1	


	DECLARE @CountRec INT = (SELECT COUNT(*) FROM #DuplicateRecords WHERE ROWNUM > 1)


IF @CountRec > 1
	   BEGIN
		


	---Setup HMTL

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)

	SET @xml = CAST(( 
	SELECT t.SupplierNumber AS 'td',
	'',
	t.AccreditationNumber as 'td'
						 
	FROM  #DuplicateRecords t WHERE t.rownum > 1 ORDER BY SupplierNumber 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

	SET @body ='<html><body><H3>Supplier Updated: Removed Duplicated Accreditation</H3>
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

		SET @subject = 'DF 15458 Remove Duplicate Accreditation(s) for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + '  Total : ' + CAST(@CountRec AS nvarchar(50))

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
		SET @body ='<html><body><H2> No Duplicates Accreditation Found </H2></body></html>'

		SET @subject = 'DF 16853 Remove Duplicate Accreditation for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + '  Total : ' + CAST(@CountRec AS nvarchar(50)) 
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

	DROP TABLE #DuplicateRecords


END
GO

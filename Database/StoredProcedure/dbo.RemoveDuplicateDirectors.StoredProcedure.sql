USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RemoveDuplicateDirectors]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[RemoveDuplicateDirectors]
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


	---Duplicate Director DataFix
IF OBJECT_ID('tempdb..#DuplicateDirectors') IS NOT NULL DROP TABLE #DuplicateDirectors

BEGIN TRY
BEGIN TRANsaction xx


		---Get Suppliers with duplicate director. (Supplier,	  
		SELECT 
			mo.SAIDNumber,
				mo.ForeignIDNumber,
				mo.ForeignPassportNumber,
			msi.SupplierNumber,
			ROW_NUMBER() OVER (
					PARTITION BY 
						COALESCE(mo.SAIDNumber, ''),
						COALESCE(mo.ForeignIDNumber, ''),
						COALESCE(mo.ForeignPassportNumber, ''),
						msi.SupplierNumber 
					ORDER BY mo.CreatedDate DESC
				) AS RowNum,
			mo.MasterOwnershipID,
			msi.MasterSupplierIdentificationID,
			mo.CreatedDate
		into #DuplicateDirectors
		FROM MasterOwnership AS mo with(nolock)
		INNER JOIN LinkMasterSupplierOwnership lmo  with(nolock)
			ON lmo.MasterOwnershipID = mo.MasterOwnershipID
		INNER JOIN MasterSupplierIdentification msi with(nolock)
			ON msi.MasterSupplierIdentificationID = lmo.MasterSupplierID
		INNER JOIN MasterSupplierDetail MSD with(nolock) ON MSD.MasterSupplierIdentificationID = MSI.MasterSupplierIdentificationID
		WHERE (mo.SAIDNumber <> '' OR mo.ForeignIDNumber <> '' OR mo.ForeignPassportNumber <> '') 
				AND msi.IsActive = 1 and mo.IsSIImport = 1

		---Update Mastercontact where there's a duplicate set it into inactive
		
		DELETE  FROM   LinkMasterSupplierOwnership
		WHERE EXISTS (
			SELECT *
			FROM #DuplicateDirectors d
			WHERE
				d.MasterOwnershipID = LinkMasterSupplierOwnership.MasterOwnershipID
				AND d.MasterSupplierIdentificationID = LinkMasterSupplierOwnership.MasterSupplierID
				AND d.RowNum > 1
		);

		---Update SI Edit date and userid
		update msi
		set EditDate = GETDATE(), EditUserID = 731243
		from MasterSupplierIdentification msi
		join #DuplicateDirectors ds on ds.SupplierNumber = msi.SupplierNumber
		where RowNum > 1


	DECLARE @CountRec INT = (SELECT COUNT(*) FROM #DuplicateDirectors WHERE ROWNUM > 1)


IF @CountRec > 1
	   BEGIN

	---Setup HMTL

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)

	SET @xml = CAST(( 
	SELECT t.SupplierNumber AS 'td',
	'',
	t.SAIDNumber as 'td'
						 
	FROM  #DuplicateDirectors t WHERE t.rownum > 1 ORDER BY SupplierNumber 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

	SET @body ='<html><body><H3>Supplier Updated: Remove Duplicate Director(s)</H3>
	<table border = 1> 
	<tr>
	<th> SupplierNumber </th>
	<th> Identification Number </th>
	</tr>'    
 
	SET @body = @body + @xml +'</table></body></html>'


	-- SETUP MAIL

	DECLARE @bodyMsg nvarchar(max)
		DECLARE @subject nvarchar(max)
		DECLARE @tableHTML nvarchar(max)

		SET @subject = 'DF 18960 Remove Duplicate Director(s) for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + '  Total : ' + CAST(@CountRec AS nvarchar(50))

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
		SET @body ='<html><body><H2> No Duplicates Directors Found </H2></body></html>'

		SET @subject = 'DF 18960 Remove Duplicate Director(s) for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + '  Total : ' + CAST(@CountRec AS nvarchar(50)) 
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

	DROP TABLE #DuplicateDirectors


END
GO

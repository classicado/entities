USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdatePrefferedAddress]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Siala Mbofholowo
-- Create date: 2023-11-00
-- Description:	Update Have PrefferedAddress to 1

-- Author:		Ntokozo Ngwenya
-- Updated date: 2024-01-18
-- Description:	Update Have PrefferedAddress to 1
--- [dbo].[UpdatePrefferedAddress] 'CSD Development Mail', 'CSD Info <csd.info@csd.gov.za>'
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[UpdatePrefferedAddress]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS

BEGIN

    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	declare @emailRecipients VARCHAR(500) ;

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za; ntokozo.ngwenya@treasury.gov.za;'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END


	---Prefered Address DataFix
IF OBJECT_ID('tempdb..#UPDATEADDRESS') IS NOT NULL DROP TABLE #UPDATEADDRESS
IF OBJECT_ID('tempdb..#tempp') IS NOT NULL DROP TABLE #tempp

BEGIN TRY
BEGIN TRANsaction xx


---Insert MAAA number into temp table
		SELECT  (SELECT TOP 1   LA.MasterAddressID FROM   LinkMasterSupplierAddress la WITH(NOLOCK)
			INNER JOIN MasterAddress ma WITH(NOLOCK) ON ma.MasterAddressID=la.MasterAddressID
			WHERE la.MasterSupplierID = msi.MasterSupplierIdentificationID 
			ORDER BY ma.EditDate DESC
			) AS MasterAddressID, msi.SUPPLIERNUMBER
			INTO #tempp
			FROM MasterSupplierIdentification msi WITH(NOLOCK) 
			WHERE msi.IsActive = 1  --1164933
			and  
			(
			SELECT   COUNT(1)FROM   LinkMasterSupplierAddress LA WITH(NOLOCK) 
			INNER JOIN MasterAddress ma WITH(NOLOCK) ON ma.MasterAddressID= la.MasterAddressID  and IsPreferred = 1
			WHERE la.MasterSupplierID = msi.MasterSupplierIdentificationID  
			) = 0 
			ORDER BY msi.SupplierNumber


		SELECT msi.SupplierNumber ,ma.MasterAddressID 
		INTO #UPDATEADDRESS
		FROM MasterAddress ma WITH(NOLOCK)
		INNER JOIN LinkMasterSupplierAddress lma WITH(NOLOCK) ON ma.MasterAddressID = lma.MasterAddressID
		INNER JOIN MasterSupplierIdentification msi WITH(NOLOCK) ON msi.MasterSupplierIdentificationID = lma.MasterSupplierID
		WHERE ma.MasterAddressID IN (SELECT MasterAddressID FROM #tempp)

		-----Update to prefered address
		UPDATE MasterAddress SET IsPreferred = 1, EditDate = GETDATE(), EditUserID = 731243
		WHERE MasterAddressID IN ( SELECT MasterAddressID FROM #UPDATEADDRESS)

		UPDATE MasterSupplierIdentification SET EditDate = GETDATE(), EditUserID = 731243
		WHERE SupplierNumber IN (SELECT SupplierNumber FROM #UPDATEADDRESS)


	IF EXISTS (SELECT 1 FROM #UPDATEADDRESS )
	   BEGIN
		DECLARE @CountRec INT = (SELECT COUNT(*) FROM #UPDATEADDRESS)
		IF  @CountRec=0 GOTO TheEndOfTheScript;


	---Setup HMTL

	DECLARE @xml NVARCHAR(MAX)
	DECLARE @body NVARCHAR(MAX)

	SET @xml = CAST(( SELECT t.SupplierNumber AS 'td'
						 
	FROM  #UPDATEADDRESS t ORDER BY SupplierNumber 
	FOR XML PATH('tr'), ELEMENTS ) AS NVARCHAR(MAX))

	SET @body ='<html><body><H3>Supplier Updated: Preferred Address Set 1</H3>
	<table border = 1> 
	<tr>
	<th> SupplierNumber </th></tr>'    
 
	SET @body = @body + @xml +'</table></body></html>'


	-- SETUP MAIL

	DECLARE @bodyMsg nvarchar(max)
		DECLARE @subject nvarchar(max)
		DECLARE @tableHTML nvarchar(max)

		SET @subject = 'Supplier Without Preferred Address for    ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + '  Total :   ' + CAST(@CountRec AS nvarchar(50))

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
		SET @body ='<html><body><H2> No preferred Address Needed to be fixed... </H2></body></html>'

		SET @subject = 'DF 10433 Set Bid Office as Preferred Address.   ' + CONVERT(VARCHAR(50),FORMAT (GETDATE(), 'dd MMM yyyy')) + '  Total:    ' + CONVERT(VARCHAR(50), @CountRec) 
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

	TheEndOfTheScript:

	DROP TABLE #UPDATEADDRESS
	DROP TABLE #tempp


END
GO

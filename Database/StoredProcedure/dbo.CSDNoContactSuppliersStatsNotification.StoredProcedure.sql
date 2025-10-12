USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CSDNoContactSuppliersStatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Ntokozo Ngwenya
-- Create date: 05-01-2024
-- Description: Daily stats and Suppliers with no contact notification
--- EXEC CSDNoContactSuppliersStatsNotification 'CSD Development Mail', 'CSD Info <csd.info@csd.gov.za>'
-- =============================================
CREATE PROCEDURE  [dbo].[CSDNoContactSuppliersStatsNotification]
	@email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS
BEGIN

SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	declare @emailRecipients VARCHAR(500);

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za; '
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za; CSD.Support@treasury.gov.za; '
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END

    DECLARE @xml NVARCHAR(MAX)
    DECLARE @body NVARCHAR(MAX)
	DECLARE @subject nvarchar(max)

	IF OBJECT_ID('tempdb..#myTempNoContact') IS NOT NULL DROP TABLE #myTempNoContact;

	CREATE TABLE #myTempNoContact( RowID int IDENTITY(1, 1),SupplierNumber VARCHAR(20));
	--Populate table with no contact first 
	INSERT INTO #myTempNoContact (SupplierNumber)  
	SELECT DISTINCT msi.SupplierNumber
	
	FROM MasterSupplierIdentification msi WITH (NOLOCK)
		INNER JOIN  MasterSupplierDetail msd WITH (NOLOCK) ON msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
		LEFT JOIN LinkMasterSupplierContact lc WITH (NOLOCK) ON lc.MasterSupplierID=msi.MasterSupplierIdentificationID
		LEFT JOIN MasterContact mc WITH (NOLOCK) ON mc.MasterContactID=lc.MasterContactID 
	WHERE mc.MasterContactID IS NULL 
		AND msi.IsActive=1 
		AND msi.SupplierStateID<>2
	
	DECLARE  @RowCounter int;
	DECLARE @NumberRecords int = (SELECT count(*) FROM #myTempNoContact );

  -- Check if supplier with no contact has been identified
    IF EXISTS (SELECT 1 FROM #myTempNoContact ) 
    BEGIN
        -- Generate email body
	SET @body = N'<html><body><p> The following active supplier(s) have no contact information:    ' + cast(  @NumberRecords as varchar(30) ) + ' <br/>	</p><table style="border-collapse: collapse; border: 1px solid black;">';
        
	-- Add table headers with border
	SET @body += N'<tr><th style="border: 1px solid black;">Supplier Number</th></tr>';
        
	
	DECLARE @SupplierNumber VARCHAR( Max);
	SET @RowCounter = 1;

	WHILE @RowCounter <= @NumberRecords
	BEGIN
		SELECT  @SupplierNumber = SupplierNumber 
		FROM #myTempNoContact
		WHERE RowID = @RowCounter
		SET @body += N'<tr><td style="border: 1px solid black;">   ' + @SupplierNumber + N'  </td></tr>';
		SET @RowCounter = @RowCounter + 1;
	END
	
	SET @body += N'</table></body></html>';

     -- Send an email only if there are duplicate accounts
		SET @subject = 'CSD Suppliers with no preferred contact for   ' + FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm')+ '   Total   '+ cast( @NumberRecords as varchar(30)) 
	 
	EXEC msdb.dbo.sp_send_dbmail 
    --@from_address = 'CSD Team<csd.support@treasury.gov.za>',
	@profile_name ='DBMail', 
	@recipients= @emailRecipients,
	@subject = @subject,
	@body = @body,
	@body_format = 'HTML' ;

    END

	ELSE 
	BEGIN
	
		SET @body = N'<html><body><h2> The active supplier(s) who have no contact information:    ' + cast(  @NumberRecords as varchar(30) ) + ' 	</H2> <br/> <br/><H2> No record found. </H2></body></html>';

		SET @subject = 'CSD Suppliers with no preferred contact for   ' + FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm')+ '   Total   '+ cast( @NumberRecords as varchar(30)) 
	 
		EXEC msdb.dbo.sp_send_dbmail 
		--@from_address = 'CSD Team<csd.support@treasury.gov.za>',
		@profile_name ='DBMail', 
		@recipients= @emailRecipients,
		@subject = @subject,
		@body = @body,
		@body_format = 'HTML' ;
	END


END
GO

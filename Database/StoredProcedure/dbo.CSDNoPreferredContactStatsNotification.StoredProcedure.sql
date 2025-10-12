USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CSDNoPreferredContactStatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Ntokozo Ngwenya
-- Create date: 05-01-2024
-- Description: Daily stats and Suppliers with no contact notification
-- =============================================
CREATE PROCEDURE  [dbo].[CSDNoPreferredContactStatsNotification]
	@email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS
BEGIN

SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	declare @emailRecipients VARCHAR(500) ;

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;  ntokozo.ngwenya@treasury.gov.za;'
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za; CSD.Support@treasury.gov.za;'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END

    DECLARE @xml NVARCHAR(MAX)
    DECLARE @body NVARCHAR(MAX)

	IF OBJECT_ID('tempdb..#myTempNoPreferredContact') IS NOT NULL DROP TABLE #myTempNoPreferredContact;

	CREATE TABLE #myTempNoPreferredContact( RowID int IDENTITY(1, 1),SupplierNumber VARCHAR(20));

		--Populate table with no preferred contact last
	INSERT INTO #myTempNoPreferredContact (SupplierNumber)  
	SELECT DISTINCT  msi.SupplierNumber
	FROM MasterSupplierIdentification msi WITH (NOLOCK) 
		INNER JOIN MasterSupplierDetail msd WITH (NOLOCK) ON msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
		OUTER APPLY (
			SELECT TOP 1 mc.* 
			FROM LinkMasterSupplierContact lc WITH (NOLOCK) 
				INNER JOIN MasterContact mc WITH (NOLOCK) ON mc.MasterContactID=lc.MasterContactID
			WHERE mc.IsPreferred=1  AND lc.MasterSupplierID=msi.MasterSupplierIdentificationID ) contact

	WHERE contact.MasterContactID IS NULL 
		AND msi.IsActive=1 
		
	
	DECLARE  @RowCounter int;
	DECLARE @NumberRecords int = (SELECT count(*) FROM #myTempNoPreferredContact );

  -- Check if supplier with no contact has been identified
    IF EXISTS (SELECT 1 FROM #myTempNoPreferredContact )
			BEGIN
				-- Generate email body
			SET @body = N'<html><body><p> The following active suppliers had no preferred contact:  ' + cast(@NumberRecords as varchar(30) ) + '<br/>	</p><table style="border-collapse: collapse; border: 1px solid black;">';
        
			-- Add table headers with border
			SET @body += N'<tr><th style="border: 1px solid black;">Supplier Number</th></tr>';
        
	
			DECLARE @SupplierNumber VARCHAR( Max);
			SET @RowCounter = 1;

			WHILE @RowCounter <= @NumberRecords
			BEGIN
				SELECT  @SupplierNumber = SupplierNumber 
				FROM #myTempNoPreferredContact
				WHERE RowID = @RowCounter
				SET @body += N'<tr><td style="border: 1px solid black;">' + @SupplierNumber + N'</td></tr>';
				SET @RowCounter = @RowCounter + 1;
			END
	
			SET @body += N'</table></body></html>';
	
		  --SELECT @body

			 -- Send an email only if there are duplicate accounts
				DECLARE @subject nvarchar(max)
				SET @subject = 'DF 10433 Set Bid Office as preferred contact   '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') +'   Total   '+  cast(@NumberRecords as varchar(30)) 
	 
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
		SET @body ='<html><body><H2> No preferred contact Needed to be fixed Found... </H2></body></html>'
		SET @subject = 'DF 10433 Set Bid Office as Preferred contact.    ' + CONVERT(VARCHAR(50),FORMAT (GETDATE(), 'dd MMM yyyy')) + '  Total:    ' +  cast(@NumberRecords as varchar(30)) 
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
END
GO

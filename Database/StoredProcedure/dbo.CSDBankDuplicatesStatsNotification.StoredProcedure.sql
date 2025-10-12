USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CSDBankDuplicatesStatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author: Sithembiso Chivambo
-- Create date: 15-02-2023
-- Description: Daily stats and duplicate bank accounts notification

-- Author: Ntokozo Ngwenya
-- Create date: 22-01-2024
-- Description: Daily stats and duplicate bank accounts notification
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[CSDBankDuplicatesStatsNotification]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za>'
AS
  BEGIN

    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	declare @emailRecipients VARCHAR(500) ;

	SET @emailRecipients =  
	CASE lower(@@servername)
		WHEN 'devcsdsqlv1\sql2012' 	THEN 'CSD.Dev@treasury.gov.za ; ntokozo.ngwenya@treasury.gov.za ; '
		WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za ; CSD.Support@treasury.gov.za ;'
		WHEN 'uatcsdsqlv1\sql2012' 	THEN 'CSD.Support@treasury.gov.za ;'
		WHEN 'uatcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za ;'
		WHEN 'prodcsdsqlv1\sql2012'	THEN 'CSD.Support@treasury.gov.za ;'
		WHEN 'prodcsdsqlv2\sql2012'	THEN 'CSD.Support@treasury.gov.za'
		WHEN 'prodcsdsqlv5'	THEN 'CSD.Support@treasury.gov.za'
	END

	
    DECLARE @xml NVARCHAR(MAX)
    DECLARE @body NVARCHAR(MAX)

	IF OBJECT_ID('tempdb..#myTempTableBankDuplicates') IS NOT NULL DROP TABLE #myTempTableBankDuplicates;

	CREATE TABLE #myTempTableBankDuplicates( RowID int IDENTITY(1, 1),SupplierNumber VARCHAR(20));

	INSERT INTO #myTempTableBankDuplicates (SupplierNumber)  
	SELECT msi.SupplierNumber
	FROM MasterSupplierIdentification msi WITH( NOLOCK)
		INNER JOIN MasterSupplierDetail msd WITH( NOLOCK) ON msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
		INNER JOIN LinkMasterBankAccount lb WITH( NOLOCK) ON lb.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
		INNER JOIN MasterBankAccount mb WITH( NOLOCK) ON mb.MasterBankAccountID=lb.MasterBankAccountID
	WHERE msi.IsActive=1 
		AND mb.IsActive=1 --and mb.BankVerificationStatusID=4
		AND msi.HaveBankAccount = 1
	GROUP BY msi.MasterSupplierIdentificationID ,msi.SupplierNumber ,mb.AccountNumber
	HAVING COUNT(*)>1

	--- Check for duplicate bank accounts
	DECLARE @RowCounter int;
	DECLARE @subject nvarchar(max)
	DECLARE @NumberRecords int = (SELECT count(*) FROM #myTempTableBankDuplicates );

	--- Check if there are duplicate verified bank accounts
    IF EXISTS (SELECT 1 FROM #myTempTableBankDuplicates )
		BEGIN
			-- Generate email body
			SET @body = N'<html><body><p> The total Supplier Numbers with Bank Accounts Duplicate:' + cast(  @NumberRecords as varchar(30) ) + '<br/>	</p><table style="border-collapse: collapse; border: 1px solid black;">';
        
			-- Add table headers with border
			SET @body += N'<tr><th style="border: 1px solid black;">Supplier Number</th></tr>';
        
			-- Iterate through duplicate accounts and add rows with border
			DECLARE @SupplierNumber VARCHAR( Max);
			SET @RowCounter = 1;

			WHILE @RowCounter <= @NumberRecords
			BEGIN
				SELECT  @SupplierNumber = SupplierNumber 
				FROM #myTempTableBankDuplicates
				WHERE RowID = @RowCounter
				SET @body += N'<tr><td style="border: 1px solid black;">' + @SupplierNumber + N'</td></tr>';
				SET @RowCounter = @RowCounter + 1;
			END
			SET @body += N'</table></body></html>';
			SET @subject = 'CSD Duplicate Bank Accounts Stats for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 
	
			EXEC msdb.dbo.sp_send_dbmail 
			@profile_name ='DBMail', 
			@recipients= @emailRecipients,
			@subject = @subject,
			@body = @body,
			@body_format = 'HTML' ;
		END
	ELSE
		BEGIN
			-- Generate email body
			SET @body = N'<html><body><H2> No Record Found... </H2><table style="border-collapse: collapse; border: 1px solid black;">';

			SET @body += N'</body></html>';

			SET @subject = 'CSD Duplicate Bank Accounts Stats for '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 
	 
			EXEC msdb.dbo.sp_send_dbmail 
			@profile_name ='DBMail', 
			@recipients= @emailRecipients,
			@subject = @subject,
			@body = @body,
			@body_format = 'HTML' ;
		END
			

END
GO

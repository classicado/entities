USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateSupplierMultiplePreferredAddress]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[UpdateSupplierMultiplePreferredAddress]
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

		IF OBJECT_ID('tempdb..#RankedAddresses') IS NOT NULL DROP TABLE #RankedAddresses

		BEGIN TRY
		BEGIN TRANsaction xx

	 -- Create a temporary table to store the results of the CTE
    CREATE TABLE #RankedAddresses (
        MasterAddressID INT,
        AddressLine1 NVARCHAR(255),
        AddressLine2 NVARCHAR(255),
        ProvinceID INT,
        DistrictID INT,
        MunicipalityID INT,
        CityID INT,
        SuburbID INT,
        AddressTypeID INT,
        IsPreferred BIT,
        AddressSource NVARCHAR(255),
        MasterSupplierID INT,
        SupplierNumber NVARCHAR(255),
        RowNum INT
    );

    -- Insert the results of the CTE into the temporary table
    WITH RankedAddresses AS (
        SELECT 
            ma.MasterAddressID,
            ma.AddressLine1,
            ma.AddressLine2,
            ma.ProvinceID,
            ma.DistrictID,
            ma.MunicipalityID,
            ma.CityID,
            ma.SuburbID,
            ma.AddressTypeID,
            ma.IsPreferred,
            l.MasterSupplierID,
            msi.SupplierNumber,
            ma.AddressSource,
            ROW_NUMBER() OVER (
                PARTITION BY 
                    ma.IsPreferred,
                  --  ma.AddressTypeID, 
                    msi.SupplierNumber 
                ORDER BY 
					ma.IsActive desc,
                    ma.AddressTypeID ASC,
                    ma.AddressSource ASC
            ) AS RowNum
        FROM 
            LinkMasterSupplierAddress l
        INNER JOIN 
            MasterAddress ma ON ma.MasterAddressID = l.MasterAddressID
        INNER JOIN 
            MasterSupplierIdentification msi ON msi.MasterSupplierIdentificationID = l.MasterSupplierID
        WHERE 
            MSI.IsActive = 1 AND ma.IsPreferred = 1
    )
    INSERT INTO #RankedAddresses
    SELECT 
        MasterAddressID,
        AddressLine1,
        AddressLine2,
        ProvinceID,
        DistrictID,
        MunicipalityID,
        CityID,
        SuburbID,
        AddressTypeID,
        IsPreferred,
        AddressSource,
        MasterSupplierID,
        SupplierNumber,
        RowNum
    FROM 
        RankedAddresses
    WHERE 
        RowNum > 1;

    -- Perform the UPDATE operations using the temporary table
    UPDATE ma 
    SET 
        IsPreferred = 0, 
        EditUserID = 731243, 
        EditDate = GETDATE()
    FROM 
        MasterAddress ma
    INNER JOIN 
        #RankedAddresses ra ON ma.MasterAddressID = ra.MasterAddressID;

    UPDATE msi 
    SET 
        EditUserID = 731243, 
        EditDate = GETDATE()
    FROM 
        MasterSupplierIdentification msi
    INNER JOIN 
        #RankedAddresses ra ON msi.MasterSupplierIdentificationID = ra.MasterSupplierID

			  	DECLARE @bodyMsg nvarchar(max)
				DECLARE @subject nvarchar(max)
				DECLARE @tableHTML nvarchar(max)

			-- Stop processing if no records affected
				DECLARE @CountRec INT
				SELECT @CountRec=COUNT(distinct SupplierNumber) FROM #RankedAddresses

			IF @CountRec > 0 
				BEGIN

				---Setup HMTL -- Variables for the email body
				DECLARE @body NVARCHAR(MAX), @columnXml NVARCHAR(MAX)
				DECLARE @batchStart INT = 1, @batchEnd INT = 1000
				DECLARE @totalBatches INT = CEILING(@CountRec * 1.0 / 1000)
    
				-- Initialize the HTML body
				SET @body = '<html><body><H3>Supplier Updated: Multiple Preferred Address</H3>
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
							FROM #RankedAddresses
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
				SET @subject = 'DF 19378: Set Multiple Preferred Address for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + ' Total : ' + CAST(@CountRec AS nvarchar(50))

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

				SET @body ='<html><body><H2>Supplier Updated: Multiple Preferred Address</H2> <br/><br/> <H2> No record(s) found to update.</H2></body></html>'

			-- SETUP MAIL
				SET @subject = 'DF 19378: Set Multiple Preferred Address for ' + FORMAT ( GETDATE() , 'dd-MM-yyyy HH:mm') + ' Total : ' + CAST(@CountRec AS nvarchar(50))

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

		DROP TABLE #RankedAddresses
GO

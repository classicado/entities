USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAddressExistsV2]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create   PROCEDURE [dbo].[GetAddressExistsV2]
    @RequestSupplierIdentificationID INT = NULL,
    @MasterSupplierIdentificationID INT = NULL,
    @SuburbID INT = NULL,
    @RequestAddressID INT = NULL,
    @MasterAddressID INT = NULL,
    @AddressTypeID INT = NULL,
    @AddressLine1 NVARCHAR(MAX) = NULL,
    @AddressLine2 NVARCHAR(MAX) = NULL,
    @ProvinceId INT = NULL,
	@CountryId int=null
AS
BEGIN
    SET NOCOUNT ON;
    
    IF @AddressLine1 IS NULL OR LTRIM(RTRIM(@AddressLine1)) = ''
    BEGIN
        SELECT CAST(0 AS BIT) AS IsDuplicate;
        RETURN;
    END
    
    IF @ProvinceId IS NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS IsDuplicate;
        RETURN;
    END
    
    DECLARE @NormalizedAddressLine1 NVARCHAR(500) = UPPER(LTRIM(RTRIM(@AddressLine1)));
    DECLARE @NormalizedAddressLine2 NVARCHAR(500) = UPPER(LTRIM(RTRIM(ISNULL(@AddressLine2, ''))));
    
    -- Error handling
    BEGIN TRY
        -- Check for duplicates with single query using EXISTS for better performance
        IF EXISTS (
            -- Check in Request tables using province
            SELECT 1
            FROM [dbo].[LinkRequestSupplier] lrs
            INNER JOIN [dbo].[Request] r ON r.[RequestID] = lrs.[RequestID]
            INNER JOIN [dbo].[MDRequestState] mrs ON mrs.[RequestStateID] = r.[RequestStateID]
                AND mrs.[Name] <> 'Closed'
            INNER JOIN [dbo].[RequestDetail] rd ON rd.[RequestID] = r.[RequestID]
            INNER JOIN [dbo].[LinkRequestAddress] lra ON lra.[RequestDetailID] = rd.[RequestDetailID]
               -- AND (@RequestAddressID IS NULL OR lra.[RequestAddressID] <> @RequestAddressID)
            INNER JOIN [dbo].[RequestAddress] ra ON ra.[RequestAddressID] = lra.[RequestAddressID]
            WHERE 
                (@RequestSupplierIdentificationID IS NULL OR lrs.RequestSupplierIdentificationID = @RequestSupplierIdentificationID)
                AND UPPER(LTRIM(RTRIM(ra.[AddressLine1]))) = @NormalizedAddressLine1
                AND UPPER(LTRIM(RTRIM(ISNULL(ra.[AddressLine2], '')))) = @NormalizedAddressLine2
                AND ra.[ProvinceId] = @ProvinceId
                AND (@AddressTypeID IS NULL OR ra.[AddressTypeID] = @AddressTypeID)
               -- AND (@SuburbID IS NULL OR ra.[SuburbID] = @SuburbID)
            
            UNION ALL
            
            -- Check in Master tables  using province
            SELECT 1
            FROM [dbo].[LinkMasterSupplierAddress] lmsa
            INNER JOIN [dbo].[MasterAddress] ma ON ma.[MasterAddressID] = lmsa.[MasterAddressID]
                --AND (@MasterAddressID IS NULL OR ma.[MasterAddressID] <> @MasterAddressID)
            WHERE 
                (@MasterSupplierIdentificationID IS NULL OR lmsa.[MasterSupplierID] = @MasterSupplierIdentificationID)
                AND UPPER(LTRIM(RTRIM(ma.[AddressLine1]))) = @NormalizedAddressLine1
                AND UPPER(LTRIM(RTRIM(ISNULL(ma.[AddressLine2], '')))) = @NormalizedAddressLine2
                AND ma.[ProvinceId] = @ProvinceId
                AND (@AddressTypeID IS NULL OR ma.[AddressTypeID] = @AddressTypeID)
                --AND (@SuburbID IS NULL OR ma.[SuburbID] = @SuburbID)

			union all

			SELECT 1
            FROM [dbo].[LinkRequestSupplier] lrs
            INNER JOIN [dbo].[Request] r ON r.[RequestID] = lrs.[RequestID]
            INNER JOIN [dbo].[MDRequestState] mrs ON mrs.[RequestStateID] = r.[RequestStateID]
                AND mrs.[Name] <> 'Closed'
            INNER JOIN [dbo].[RequestDetail] rd ON rd.[RequestID] = r.[RequestID]
            INNER JOIN [dbo].[LinkRequestAddress] lra ON lra.[RequestDetailID] = rd.[RequestDetailID]
               -- AND (@RequestAddressID IS NULL OR lra.[RequestAddressID] <> @RequestAddressID)
            INNER JOIN [dbo].[RequestAddress] ra ON ra.[RequestAddressID] = lra.[RequestAddressID]
            WHERE 
                (@RequestSupplierIdentificationID IS NULL OR lrs.RequestSupplierIdentificationID = @RequestSupplierIdentificationID)
                AND UPPER(LTRIM(RTRIM(ra.[AddressLine1]))) = @NormalizedAddressLine1
                AND UPPER(LTRIM(RTRIM(ISNULL(ra.[AddressLine2], '')))) = @NormalizedAddressLine2
                AND ra.[CountryID] = @CountryId
                AND (@AddressTypeID IS NULL OR ra.[AddressTypeID] = @AddressTypeID)
             
			  UNION ALL
            
            -- Check in Master tables using country id
            SELECT 1
            FROM [dbo].[LinkMasterSupplierAddress] lmsa
            INNER JOIN [dbo].[MasterAddress] ma ON ma.[MasterAddressID] = lmsa.[MasterAddressID]
                --AND (@MasterAddressID IS NULL OR ma.[MasterAddressID] <> @MasterAddressID)
            WHERE 
                (@MasterSupplierIdentificationID IS NULL OR lmsa.[MasterSupplierID] = @MasterSupplierIdentificationID)
                AND UPPER(LTRIM(RTRIM(ma.[AddressLine1]))) = @NormalizedAddressLine1
                AND UPPER(LTRIM(RTRIM(ISNULL(ma.[AddressLine2], '')))) = @NormalizedAddressLine2
                AND ma.[CountryID] = @CountryId
                AND (@AddressTypeID IS NULL OR ma.[AddressTypeID] = @AddressTypeID)
                --AND (@SuburbID IS NULL OR ma.[SuburbID] = @SuburbID)


        )
        BEGIN
            SELECT CAST(1 AS BIT) AS IsDuplicate;
        END
        ELSE
        BEGIN
            SELECT CAST(0 AS BIT) AS IsDuplicate;
        END
        
    END TRY
    BEGIN CATCH
       
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();
        
        SELECT CAST(0 AS BIT) AS IsDuplicate;
        
    END CATCH
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierDeletionDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetSupplierDeletionDetails] 
    @SupplierNumber NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    -- Declare a variable to store the MasterSupplierIdentificationID
    DECLARE @MasterSupplierIdentificationID INT;

    -- Retrieve details from MasterSupplierIdentification
    SELECT TOP 1 @MasterSupplierIdentificationID = MasterSupplierIdentificationID
    FROM MasterSupplierIdentification
    WHERE SupplierNumber = @SupplierNumber and SupplierStateID = 2;

    -- Check if the SupplierNumber exists in MasterSupplierIdentification
    IF @MasterSupplierIdentificationID IS NOT NULL
    BEGIN
        -- Return a combined result set with required fields
        SELECT 
            MSI.MasterSupplierIdentificationID,
            MSI.SupplierNumber,
			case when rsi.IsActive = 0 then 'InActive' else 'Active' end as [IsActive],
			CASE WHEN RSI.SupplierStateID = 2 THEN 'Deleted' else 'Not Deleted' end as [SupplierState],
            RSI.CreateUserID,
            RSI.EditDate,
            CD.Email,
            CD.Name,
            CD.Surname
        FROM MasterSupplierIdentification MSI
        INNER JOIN RequestSupplierIdentification RSI
            ON MSI.MasterSupplierIdentificationID = RSI.MasterSupplierIdentificationID
        INNER JOIN ContactDetails CD
            ON RSI.EditUserID = CD.UserID
        WHERE MSI.SupplierNumber = @SupplierNumber
          AND RSI.SupplierStateID = 2
        ORDER BY RSI.CreatedDate DESC;
    END
    ELSE
    BEGIN
        PRINT 'No deleted supplier found with the provided SupplierNumber.';
    END
END
GO

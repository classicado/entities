USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierIdentificationListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MasterSupplierIdentification for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierIdentificationListSearch]
    @SearchValue VARCHAR(500)
AS
    BEGIN
        SET NOCOUNT ON;

        SET @SearchValue = ISNULL(@SearchValue, '');

        SELECT
		  [MasterSupplierIdentificationID]
		  ,[SupplierNumber]
		  ,[SupplierInactiveReason]
		  ,[IsAssociated]
		  ,[IsActive]
		  ,[SupplierInactiveDate]
		  ,[CreateUserID]
		  ,[CreatedDate]
		  ,[EditUserID]
		  ,[EditDate]
		  ,[SupplierRegistrationSecurityNumber]
		  ,[HaveBankAccount]
		  ,[SupplierStateID]
		  ,[TmpExpiryDate]
		  ,[TmpExtendReason]
        FROM
            [MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            ([SupplierNumber] LIKE '%' + @SearchValue + '%')
        ORDER BY
            [SupplierNumber];
    END

GO

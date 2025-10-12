USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierIdentificationListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestSupplierIdentification for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSupplierIdentificationListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
	   [RequestSupplierIdentificationID]
	   ,[SupplierRequestNumber]
	   ,[SupplierNumber]
	   ,[SupplierInactiveReason]
	   ,[IsAssociated]
	   ,[IsActive]
	   ,[SupplierInactiveDate]
	   ,[CreateUserID]
	   ,[CreatedDate]
	   ,[EditUserID]
	   ,[EditDate]
	   ,[MasterSupplierIdentificationID]
	   ,[HaveBankAccount]
	   ,[SupplierStateID]
	   ,[TmpExpiryDate]
	   ,[TmpExtendReason]
    FROM
        [RequestSupplierIdentification] WITH(NOLOCK)
    WHERE
        ([SupplierRequestNumber] LIKE '%' + @SearchValue + '%' )
    ORDER BY
        [SupplierRequestNumber];
END

GO

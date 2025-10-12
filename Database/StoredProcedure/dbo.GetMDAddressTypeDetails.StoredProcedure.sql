USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDAddressTypeDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDAddressType
-- =============================================
CREATE PROCEDURE [dbo].[GetMDAddressTypeDetails] 
	@AddressTypeID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
		 [AddressTypeID]
		,[Name]
		,[IsActive]
		,[Code]
		,[EffectiveDate]
    FROM
        [dbo].[MDAddressType] WITH(NOLOCK)
    WHERE
        [AddressTypeID] = @AddressTypeID
	ORDER BY Name;
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRestrictedSuppliersDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDRestrictedSuppliers
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRestrictedSuppliersDetails]
(
    @RestrictedSupplierID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [RestrictedSupplierID],
        [Name],
        [Code],
        [IdentificationNumber],
        [Reason],
        [PeriodFrom],
        [PeriodTo],
        [AuthorisedBy],
        [IsActive],
        [EffectiveDate]
        
	FROM
        [MDRestrictedSuppliers] WITH(NOLOCK)
	WHERE
		RestrictedSupplierID = @RestrictedSupplierID
        
END

GO

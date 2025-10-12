USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEEEnterpriseTypeDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBBBEEEnterpriseType
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEEEnterpriseTypeDetails]
(
    @EnterpriseTypeID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [EnterpriseTypeID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate],
        [NumberOfElementsRequired]
	FROM
        [MDBBBEEEnterpriseType]
	WHERE
		EnterpriseTypeID = @EnterpriseTypeID
        
END
GO

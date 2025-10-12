USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SelectMDAssociationDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDAssociation
-- =============================================
CREATE PROCEDURE [dbo].[SelectMDAssociationDetails] 
	@AssociationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [AssociationID]
        ,[Name]
        ,[Code]
        ,[IsActive]
        ,[EffectiveDate]
    FROM
        [dbo].[MDAssociation] WITH(NOLOCK)
    WHERE
        [AssociationID] = @AssociationID;
END

GO

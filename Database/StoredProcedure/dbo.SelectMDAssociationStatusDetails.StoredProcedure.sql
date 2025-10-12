USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SelectMDAssociationStatusDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDAssociationStatus
-- =============================================
CREATE PROCEDURE [dbo].[SelectMDAssociationStatusDetails]
    @AssociationStatusID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [AssociationStatusID]
           ,[Name]
           ,[IsActive]
           ,[EffectiveDate]
        FROM
            [dbo].[MDAssociationStatus] WITH(NOLOCK)
        WHERE
            [AssociationStatusID] = @AssociationStatusID;
    END

GO

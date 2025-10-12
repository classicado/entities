USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRestrictionStatusList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Abram Mmako
-- Create date:
-- Description:	Selects a list of all RestrictionStatus
-- =============================================
CREATE PROCEDURE [dbo].[GetRestrictionStatusList]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MDSupplierRestrictionStatusID]
        ,[Name]
    FROM
        [dbo].[MDSupplierRestrictionStatus] WITH (NOLOCK)
END


GO

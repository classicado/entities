USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDMyRFQStatusList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Hlayiseka Makaringi
-- Create date:2022-06-15
-- Description:	Selects a list of all MDRFQStatus for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDMyRFQStatusList] 
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MDMyRFQStatusID]
        ,[Name]
    FROM
        [dbo].[MDMyRFQStatus] WITH (NOLOCK)
    
END
GO

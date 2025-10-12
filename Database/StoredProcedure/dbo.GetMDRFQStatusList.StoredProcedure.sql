USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRFQStatusList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects a list of all MDRFQStatus for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRFQStatusList] 
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [MDRFQStatusID]
        ,[Name]
    FROM
        [dbo].[MDRFQStatus] WITH (NOLOCK)
    UNION
    SELECT
         MDRFQAuthoriserStatusID+100 as [MDRFQStatusID]
        ,[Name]
    FROM
        [dbo].[MDRFQAuthoriserStatus] WITH (NOLOCK)
END
GO

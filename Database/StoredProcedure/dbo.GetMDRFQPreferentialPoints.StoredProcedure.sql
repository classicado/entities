USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRFQPreferentialPoints]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================================================
-- Author	   :Phumudzo Mamphaga
-- Create date :2022-09-29
-- Description :Get MD RFQPreferentialPoints
-- Usage	   :[dbo].[GetMDRFQPreferentialPoints]
-- ==========================================================================
CREATE PROCEDURE [dbo].[GetMDRFQPreferentialPoints]
AS
BEGIN
    SET NOCOUNT ON;

     SELECT [MDRFQPreferentialPointsID] ,[Name]  FROM [dbo].[MDRFQPreferentialPoints]  WITH (NOLOCK)
	 ORDER BY [MDRFQPreferentialPointsID] ASC
END
GO

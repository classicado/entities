USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterOwnershipDemographicV2]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author: 
-- Create date: 
-- Description: 
-- Example:  
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterOwnershipDemographicV2]
    @OwnershipID INT
AS
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

SELECT 
	   MD.Code
  FROM MasterOwnership MO 
  JOIN LinkMasterOwnershipDemographics LMOD WITH(NOLOCK) ON LMOD.MasterOwnershipID = MO.MasterOwnershipID
  JOIN MDDemographics MD WITH(NOLOCK) ON MD.DemographicsID = LMOD.DemographicsID
 WHERE MO.MasterOwnershipID = @OwnershipID


GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterOwnerDemographics]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[DeleteMasterOwnerDemographics] 
	   @MasterOwnershipID int
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@MasterOwnershipID > 0)
	BEGIN
		DELETE FROM [dbo].[LinkMasterOwnershipDemographics]
		WHERE( [dbo].[LinkMasterOwnershipDemographics].[MasterOwnershipID] = @MasterOwnershipID );
	END;
END;
GO

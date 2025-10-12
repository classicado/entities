USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestOwnerDemographics]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[DeleteRequestOwnerDemographics] 
	   @RequestOwnershipID int
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@RequestOwnershipID > 0)
	BEGIN
		DELETE FROM [dbo].[LinkRequestOwnershipDemographics]
		WHERE( [dbo].[LinkRequestOwnershipDemographics].[RequestOwnershipID] = @RequestOwnershipID );
	END;
END;
GO

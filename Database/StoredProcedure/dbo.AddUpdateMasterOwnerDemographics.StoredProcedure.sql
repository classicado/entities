USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterOwnerDemographics]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[AddUpdateMasterOwnerDemographics] 
	   @MasterOwnershipID int, @DemographicsID int
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@MasterOwnershipID > 0)
	BEGIN
		IF NOT EXISTS
		(
			SELECT [MasterOwnershipID]
			FROM [dbo].[LinkMasterOwnershipDemographics] AS A
			WHERE( 
					A.[MasterOwnershipID] = @MasterOwnershipID AND 
				    A.[DemographicsID] = @DemographicsID
				 )
		)
		BEGIN

			INSERT INTO [dbo].[LinkMasterOwnershipDemographics]( [DemographicsID], [MasterOwnershipID] )
			VALUES( @DemographicsID, @MasterOwnershipID );
		END;
	END;
END;
GO

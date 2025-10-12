USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestOwnerDemographics]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[AddUpdateRequestOwnerDemographics] 
	   @RequestOwnershipID int, @DemographicsID int
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF(@RequestOwnershipID > 0)
	BEGIN
		IF NOT EXISTS
		(
			SELECT [RequestOwnershipID]
			FROM [dbo].[LinkRequestOwnershipDemographics] AS A
			WHERE( 
					A.[RequestOwnershipID] = @RequestOwnershipID AND 
				    A.[DemographicsID] = @DemographicsID
				 )
		)
		BEGIN

			INSERT INTO [dbo].[LinkRequestOwnershipDemographics]( [DemographicsID], [RequestOwnershipID] )
			VALUES( @DemographicsID, @RequestOwnershipID );
		END;
	END;
END;
GO

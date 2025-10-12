USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterBBBEEDemographicsBreakdownDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterBBBEEDemographicsBreakdownDetails]
(
    @MasterBBBEEDemographicsBreakdownID int,
    @MasterBBBEEGenderClassificationID int,
    @DemographicsID int,
    @Value int,
    @Percentage numeric(18,2),
    @MasterBBBEEDemographicsBreakdownIDOut int Output    
)
AS
BEGIN
	SET NOCOUNT ON;

IF(@MasterBBBEEDemographicsBreakdownID = 0)
	BEGIN
		INSERT INTO [dbo].[MasterBBBEEDemographicsBreakdownDetails]
		(
			[MasterBBBEEGenderClassificationID],
			[DemographicsID],
			[Value],
			[Percentage]
		)
		VALUES
		(
			@MasterBBBEEGenderClassificationID,
			@DemographicsID,
			@Value,
			@Percentage
		)

		SET @MasterBBBEEDemographicsBreakdownIDOut = SCOPE_IDENTITY()

	END
ELSE
	BEGIN

		UPDATE [dbo].[MasterBBBEEDemographicsBreakdownDetails]
		SET
			[MasterBBBEEGenderClassificationID] = @MasterBBBEEGenderClassificationID,
			[DemographicsID] = @DemographicsID,
			[Value] = @Value,
			[Percentage] = @Percentage
    
		WHERE
			[MasterBBBEEDemographicsBreakdownID] = @MasterBBBEEDemographicsBreakdownID

		SET @MasterBBBEEDemographicsBreakdownIDOut = @MasterBBBEEDemographicsBreakdownID

	END
END




GO

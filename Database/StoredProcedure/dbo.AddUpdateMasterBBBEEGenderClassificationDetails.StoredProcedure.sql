USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterBBBEEGenderClassificationDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterBBBEEGenderClassificationDetails]
(
    @MasterBBBEEGenderClassificationID int,
    @MasterBBBEEDetailsID int,
    @GenderID int,
    @EthnicGroupID int,
    @Value int,
    @Percentage numeric(18,2),
    @MasterBBBEEGenderClassificationIDOut int Output    
)
AS
BEGIN
	SET NOCOUNT ON;

IF(@MasterBBBEEGenderClassificationID = 0)
	BEGIN
		INSERT INTO [dbo].[MasterBBBEEGenderClassificationDetails]
		(
			[MasterBBBEEDetailsID],
			[GenderID],
			[EthnicGroupID],
			[Value],
			[Percentage]
		)
		VALUES
		(
			@MasterBBBEEDetailsID,
			@GenderID,
			@EthnicGroupID,
			@Value,
			@Percentage
		)

		SET @MasterBBBEEGenderClassificationIDOut = SCOPE_IDENTITY()

	END
ELSE
	BEGIN

		UPDATE [dbo].[MasterBBBEEGenderClassificationDetails]
		SET
			[MasterBBBEEDetailsID] = @MasterBBBEEDetailsID,
			[GenderID] = @GenderID,
			[EthnicGroupID] = @EthnicGroupID,
			[Value] = @Value,
			[Percentage] = @Percentage
    
		WHERE
			[MasterBBBEEGenderClassificationID] = @MasterBBBEEGenderClassificationID

		SET @MasterBBBEEGenderClassificationIDOut = @MasterBBBEEGenderClassificationID

	END
END




GO

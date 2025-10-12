USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestBBBEEGenderClassificationDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestBBBEEGenderClassificationDetails]
(
    @MasterBBBEEGenderClassificationID int,
    @RequestBBBEEGenderClassificationID int,

    @RequestBBBEEDetailsID int,
    @GenderID int,
    @EthnicGroupID int,
    @Value int,    
    @Percentage numeric(18,2),
    @RequestBBBEEGenderClassificationIDOut int Output    
)
AS
BEGIN
	SET NOCOUNT ON;

IF(@RequestBBBEEGenderClassificationID = 0)
	BEGIN
		INSERT INTO [dbo].[RequestBBBEEGenderClassificationDetails]
		(
			[RequestBBBEEDetailsID],
			[GenderID],
			[EthnicGroupID],
			[Value],
			[Percentage],
			[MasterBBBEEGenderClassificationID]
		)
		VALUES
		(
			@RequestBBBEEDetailsID,
			@GenderID,
			@EthnicGroupID,
			@Value,
			@Percentage,
			@MasterBBBEEGenderClassificationID
		)

		SET @RequestBBBEEGenderClassificationIDOut = SCOPE_IDENTITY()

	END
ELSE
	BEGIN
	IF (@MasterBBBEEGenderClassificationID > 0)
	BEGIN
	
		UPDATE [dbo].[RequestBBBEEGenderClassificationDetails]
		SET
			[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID,
			[GenderID] = @GenderID,
			[EthnicGroupID] = @EthnicGroupID,
			[Value] = @Value,
			[Percentage] = @Percentage,
			[MasterBBBEEGenderClassificationID] = @MasterBBBEEGenderClassificationID
    
		WHERE
			[RequestBBBEEGenderClassificationID] = @RequestBBBEEGenderClassificationID

		SET @RequestBBBEEGenderClassificationIDOut = @RequestBBBEEGenderClassificationID
	   END
	   ELSE
	   BEGIN       	
	
		UPDATE [dbo].[RequestBBBEEGenderClassificationDetails]
		SET
			[RequestBBBEEDetailsID] = @RequestBBBEEDetailsID,
			[GenderID] = @GenderID,
			[EthnicGroupID] = @EthnicGroupID,
			[Value] = @Value,
			[Percentage] = @Percentage
    
		WHERE
			[RequestBBBEEGenderClassificationID] = @RequestBBBEEGenderClassificationID

		SET @RequestBBBEEGenderClassificationIDOut = @RequestBBBEEGenderClassificationID
        END
	END
END




GO

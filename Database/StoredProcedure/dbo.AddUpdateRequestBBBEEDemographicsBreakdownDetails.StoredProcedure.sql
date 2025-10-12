USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestBBBEEDemographicsBreakdownDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestBBBEEDemographicsBreakdownDetails]
(
    @MasterBBBEEDemographicsBreakdownID int,
    @RequestBBBEEDemographicsBreakdownID int,

    @RequestBBBEEGenderClassificationID int,
    @DemographicsID int,
    @Value int,
    @Percentage numeric(18,2),
    @RequestBBBEEDemographicsBreakdownIDOut int Output    
)
AS
BEGIN
	SET NOCOUNT ON;

IF(@RequestBBBEEDemographicsBreakdownID = 0)
	BEGIN
		INSERT INTO [dbo].[RequestBBBEEDemographicsBreakdownDetails]
		(
			[RequestBBBEEGenderClassificationID],
			[DemographicsID],
			[Value],
			[Percentage],
			[MasterBBBEEDemographicsBreakdownID]
		)
		VALUES
		(
			@RequestBBBEEGenderClassificationID,
			@DemographicsID,
			@Value,
			@Percentage,
			@MasterBBBEEDemographicsBreakdownID
		)

		SET @RequestBBBEEDemographicsBreakdownIDOut = SCOPE_IDENTITY()

	END
ELSE
	BEGIN
	IF (@MasterBBBEEDemographicsBreakdownID > 0)
	    BEGIN
     	
		    UPDATE [dbo].[RequestBBBEEDemographicsBreakdownDetails]
		    SET
			    [RequestBBBEEGenderClassificationID] = @RequestBBBEEGenderClassificationID,
			    [DemographicsID] = @DemographicsID,
			    [Value] = @Value,
			    [Percentage] = @Percentage,
			    [MasterBBBEEDemographicsBreakdownID] = @MasterBBBEEDemographicsBreakdownID
    
		    WHERE
			    [RequestBBBEEDemographicsBreakdownID] = @RequestBBBEEDemographicsBreakdownID

		    SET @RequestBBBEEDemographicsBreakdownIDOut = @RequestBBBEEDemographicsBreakdownID    	
		    
	    END
	ELSE
	    BEGIN   
		    UPDATE [dbo].[RequestBBBEEDemographicsBreakdownDetails]
		    SET
			    [RequestBBBEEGenderClassificationID] = @RequestBBBEEGenderClassificationID,
			    [DemographicsID] = @DemographicsID,
			    [Value] = @Value,
			    [Percentage] = @Percentage
    
		    WHERE
			    [RequestBBBEEDemographicsBreakdownID] = @RequestBBBEEDemographicsBreakdownID

		    SET @RequestBBBEEDemographicsBreakdownIDOut = @RequestBBBEEDemographicsBreakdownID 	
	    END

	END
END




GO

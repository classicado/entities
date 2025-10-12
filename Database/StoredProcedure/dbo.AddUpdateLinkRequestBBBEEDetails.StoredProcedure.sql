USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestBBBEEDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestBBBEEDetails
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestBBBEEDetails]
(
    @RequestBBBEEDetailsID int,
    @RequestDetailID int    
)
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
	IF NOT EXISTS (SELECT 1 FROM [LinkRequestBBBEEDetails] WITH(NOLOCK) WHERE RequestBBBEEDetailsID = @RequestBBBEEDetailsID AND RequestDetailID = @RequestDetailID)
	BEGIN

		INSERT INTO [dbo].[LinkRequestBBBEEDetails]
		(
			[RequestBBBEEDetailsID],
			[RequestDetailID]
		)
		VALUES
		(
			@RequestBBBEEDetailsID,
			@RequestDetailID
		)

	END
END
GO

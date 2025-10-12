USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestOwnershipDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestOwnership
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestOwnershipDetails]
	@RequestDetailID Int,
	@RequestOwnershipID Int
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [RequestDetailID],
        [RequestOwnershipID]
	FROM
        [dbo].[LinkRequestOwnership] WITH(NOLOCK)
	WHERE
		[RequestDetailID] = @RequestDetailID
		AND [RequestOwnershipID] = @RequestOwnershipID;
END

GO

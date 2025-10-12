USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkSubsetActionDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkSubsetAction
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkSubsetActionDetails]
(
	@RequestSubsetID Int,
	@RequestActionID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestSubsetID,
        RequestActionID
        
	FROM
        LinkSubsetAction WITH(NOLOCK)
	WHERE
		RequestSubsetID = @RequestSubsetID
		AND RequestActionID = @RequestActionID
END

GO

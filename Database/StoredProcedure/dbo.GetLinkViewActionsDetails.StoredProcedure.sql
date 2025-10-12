USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkViewActionsDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkViewActions
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkViewActionsDetails]
(
	@LinkViewActionID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        LinkViewActionID,
        SystemViewID,
        SystemActionID
        
	FROM
        LinkViewActions WITH(NOLOCK)
	WHERE
		LinkViewActionID = @LinkViewActionID
END

GO

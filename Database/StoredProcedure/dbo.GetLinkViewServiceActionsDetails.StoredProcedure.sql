USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkViewServiceActionsDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkViewServiceActions
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkViewServiceActionsDetails]
(
	@LinkViewServiceActionID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        LinkViewServiceActionID,
        ServiceControllerActionID,
        SystemViewID
        
	FROM
        LinkViewServiceActions WITH(NOLOCK)
	WHERE
		LinkViewServiceActionID = @LinkViewServiceActionID
END

GO

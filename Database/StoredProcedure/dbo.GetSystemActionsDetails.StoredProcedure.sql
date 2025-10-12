USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemActionsDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified SystemActions
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemActionsDetails]
(
	@SystemActionID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        SystemActionID,
        Name,
        EventCode
        
	FROM
        SystemActions WITH(NOLOCK)
	WHERE
		SystemActionID = @SystemActionID
END

GO

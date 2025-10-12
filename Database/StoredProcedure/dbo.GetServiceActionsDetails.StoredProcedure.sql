USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetServiceActionsDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified ServiceActions
-- =============================================
CREATE PROCEDURE [dbo].[GetServiceActionsDetails]
(
	@ServiceActionID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        ServiceActionID,
        ActionName
        
	FROM
        ServiceActions WITH(NOLOCK)
	WHERE
		ServiceActionID = @ServiceActionID
END

GO

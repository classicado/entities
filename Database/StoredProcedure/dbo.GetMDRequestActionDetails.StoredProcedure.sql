USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRequestActionDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDRequestAction
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRequestActionDetails]
(
	@RequestActionID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestActionID,
        Name,
        Description
        
	FROM
        MDRequestAction WITH(NOLOCK)
	WHERE
		RequestActionID = @RequestActionID
	ORDER BY Name
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemViewsDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified SystemViews
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemViewsDetails]
(
	@SystemViewID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        SystemViewID,
        Name,
        Description,
        EventCode
        
	FROM
        SystemViews WITH(NOLOCK)
	WHERE
		SystemViewID = @SystemViewID
END

GO

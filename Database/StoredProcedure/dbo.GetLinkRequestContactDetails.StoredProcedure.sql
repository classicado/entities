USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestContactDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestContact
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestContactDetails]
(
	@RequestContactID Int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestDetailID,
        RequestContactID
        
	FROM
        LinkRequestContact WITH(NOLOCK)
	WHERE RequestContactID = @RequestContactID
END

GO

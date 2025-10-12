USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSubsetDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestSubset
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSubsetDetails]
(
	@RequestSubsetID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestSubsetID,
        Name
        
	FROM
        RequestSubset WITH(NOLOCK)
	WHERE
		RequestSubsetID = @RequestSubsetID
END

GO

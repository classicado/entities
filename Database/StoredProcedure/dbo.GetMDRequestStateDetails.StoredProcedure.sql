USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRequestStateDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDRequestState
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRequestStateDetails]
(
	@RequestStateID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestStateID,
        Name,
        Description,
        TaxDescription
        
	FROM
        MDRequestState WITH(NOLOCK)
	WHERE
		RequestStateID = @RequestStateID
	ORDER BY Name
END

GO

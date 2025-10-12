USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestDetailListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestDetail for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestDetailListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
		    [RequestDetailID]
		   ,[RequestID]
		   ,[RequestDetailActionID]
		   ,[RequestStateID]
		   ,[CreatedUserID]
		   ,[CreatedDate]
		   ,[EditUserID]
		   ,[EditDate]
		   ,[AllowRemove]
	FROM
        [dbo].[RequestDetail] WITH(NOLOCK)
END


GO

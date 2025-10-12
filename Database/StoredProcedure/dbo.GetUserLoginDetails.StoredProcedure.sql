USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserLoginDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified UserLogin
-- =============================================
CREATE PROCEDURE [dbo].[GetUserLoginDetails]
	@UserID Int
AS
BEGIN
	SET NOCOUNT ON;

	 SELECT top 1
        [UserID]
        ,[Token]
        ,[TokenCreatedDateTime]
        ,[TokenExpireDateTime]
    FROM
        [dbo].[UserLogin] WITH(NOLOCK)
    WHERE
        [UserID] = @UserID
	ORDER BY
		[TokenCreatedDateTime] Desc
END
GO

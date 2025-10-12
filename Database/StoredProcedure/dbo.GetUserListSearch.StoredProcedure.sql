USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all User for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetUserListSearch]
	@SearchValue VARCHAR(500)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '');

	SELECT
		 [UserID]
		,[UserIdentity]
		,[Password]
		,[LockoutEnabled]
		,[LoginRetry]
		,[LoginTime]
		,[IsActive]
		,[SuspendTime]
		,[SuspendCount]
		,[CreateDate]
		,[EditDate]
		,[IsAccountVerified]
	FROM
        [User] WITH(NOLOCK);
END
GO

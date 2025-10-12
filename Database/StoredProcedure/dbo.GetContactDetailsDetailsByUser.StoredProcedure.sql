USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetContactDetailsDetailsByUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects the details for the specified ContactDetails
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/02/28
-- Description:	Added column [IsInternationalCellNo]
-- Author:		Wickus Odendaal
-- Create date: 2016/09/07
-- Description:	Removed column [IsInternationalCellNo]
-- =============================================
CREATE PROCEDURE [dbo].[GetContactDetailsDetailsByUser]
	@UserID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		 [ContactDetailsID]
		,[UserID]
		,[RequestContactID]
		,[Email]
		,[Name]
		,[Surname]
		,[TelephoneNumber]
		,[CellphoneNumber]
		,[FaxNumber]
		,[TollFreeNumber]
		,[WebsiteAddress]
		,[CreatedUserID]
		,[CreateDate]
		,[EditUserID]
		,[EditDate]
		,ISNULL([IDTypeID], 0) AS [IDTypeID]
		,[SAIDNumber]
		,[ForeignIDNumber]
		,[ForeignPassportNumber]
		,[WorkPermit]
		,(Select count(*)  from LinkUserRole lur with(nolock) INNER JOIN UserRole ur with(nolock) on ur.RoleID = lur.RoleID where lur.UserID = @UserID and ur.RoleID <> 5 and ur.IsOoSRole = 1  )  as UIOosUserRolesCount
	FROM
        [dbo].[ContactDetails] WITH(NOLOCK)
	WHERE
		[UserID] = @UserID;
END
GO

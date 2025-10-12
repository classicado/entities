USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOrganOfStateContactDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2015-05-30
-- Description:	Selects the details for the specified UserID

CREATE PROCEDURE [dbo].[GetOrganOfStateContactDetails]
	@UserID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		 C.[UserID]
		,[Email]
		,[Name]
		,[Surname]
		,[CellphoneNumber]
		,ISNULL([IDTypeID], 0) AS [IDTypeID]
		,[SAIDNumber]
		,[ForeignIDNumber]
		,[ForeignPassportNumber]
		,[WorkPermit]
		,ISNULL(LOU.[OrganOfStateID], 0) AS [OrganOfStateID]
		,CASE WHEN  LOU.[OoSEmailMismatchReasonID] IS NULL THEN
			'default'
		ELSE
			(SELECT TOP 1 CAST(R.OoSEmailMismatchReasonID AS VARCHAR(10)) + '|' + R.Code 
			FROM MDOoSEmailMismatchReason R WITH(NOLOCK) 
			WHERE R.OoSEmailMismatchReasonID = LOU.[OoSEmailMismatchReasonID]) END AS [OoSEmailMismatchReasonID]
		,ISNULL(LOU.[OoSEmailMismatchReason], '') AS [OoSEmailMismatchReason]
		,CAST (CASE WHEN EXISTS(SELECT * 
								FROM LinkUserRole LUR WITH(NOLOCK) 
								JOIN UserRole UR ON UR.RoleID = LUR.RoleID
								WHERE UR.EventCode LIKE 'ROLE_ORGANSOS_MAIN' AND LUR.UserID = @UserID) THEN 
								1 
								ELSE 
								0 END AS BIT) AS HasPrimaryOoSRole
	FROM [dbo].[ContactDetails] C WITH(NOLOCK)
	LEFT JOIN [dbo].[LinkOrganOfStateUser] LOU
	ON LOU.UserID = C.UserID
	WHERE
		C.[UserID] = @UserID;
END


GO

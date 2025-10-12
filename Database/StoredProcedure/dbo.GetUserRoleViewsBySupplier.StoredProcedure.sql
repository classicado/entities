USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetUserRoleViewsBySupplier]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/04/29
-- Description:	Selects a list of view the user has access to
-- =============================================
CREATE PROCEDURE [dbo].[GetUserRoleViewsBySupplier]
(
	@UserID int,
	@SupplierIdentificationID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    SELECT Distinct
		LVA.LinkViewActionID,
		UR.RoleID,
		UR.EventCode AS RoleEventCode,
		SV.SystemViewID,
		SV.EventCode AS SystemViewEventCode,
		SV.Name aS SystemViewName,
		SA.SystemActionID,
		SA.EventCode AS SystemActionEventCode,
		SA.Name AS SystemActionName
	FROM
		UserRole UR WITH(NOLOCK)
		INNER JOIN LinkRoleViewActions LRVA WITH(NOLOCK)
			ON LRVA.RoleID = UR.RoleID
		INNER JOIN LinkViewActions LVA WITH(NOLOCK)
			ON LVA.LinkViewActionID = LRVA.LinkViewActionID
		INNER JOIN SystemViews SV WITH(NOLOCK)
			ON SV.SystemViewID = LVA.SystemViewID
		INNER JOIN SystemActions SA WITH(NOLOCK)
			ON SA.SystemActionID = LVA.SystemActionID
	WHERE
		UR.RoleID IN (
				SELECT
					A.RoleID
				FROM
					[dbo].[LinkRequestSupplierUser] A WITH(NOLOCK)
					INNER JOIN [dbo].[RequestSupplierIdentification] B WITH(NOLOCK) 
						ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
					LEFT JOIN [dbo].[RequestSupplierDetail] C WITH(NOLOCK) 
						ON C.[RequestSupplierIdentificationID] = B.[RequestSupplierIdentificationID] 
					AND C.[RequestSupplierIdentificationID] = @SupplierIdentificationID
					INNER JOIN [dbo].[LinkRequestSupplier] D WITH(NOLOCK) 
						ON D.[RequestSupplierIdentificationID] = B.[RequestSupplierIdentificationID]
					INNER JOIN [dbo].[Request] E  WITH(NOLOCK)
						ON E.[RequestID] = D.[RequestID] 
						AND E.[RequestStateID] <> 5 --Not Closed
				WHERE
					A.UserID = @UserID
				UNION
				SELECT
					A.RoleID
				FROM
					[dbo].[LinkMasterSupplierUser] A WITH(NOLOCK)
					INNER JOIN [dbo].[MasterSupplierIdentification] B WITH(NOLOCK) 
						ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
						AND B.[MasterSupplierIdentificationID] = @SupplierIdentificationID
					LEFT JOIN [dbo].[MasterSupplierDetail] C WITH(NOLOCK) 
						ON C.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
					LEFT JOIN [dbo].[RequestSupplierIdentification] D WITH(NOLOCK) 
						ON D.[SupplierNumber] = B.[SupplierNumber] 
						AND D.[SupplierNumber] IS NULL
				WHERE
					A.UserID = @UserID
			)
END


GO

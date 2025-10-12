USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetSupplierSubClassification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 04-04-2022
-- Description:	Get list of Get Supplier Sub Classification
-- Usage:		EXEC [dbo].[RPTGetSupplierSubClassification]
-- =============================================
Create   PROCEDURE [dbo].[RPTGetSupplierSubClassification]
 @UserId int
AS
BEGIN
	SET NOCOUNT ON;

	SET transaction isolation level read uncommitted;

	IF OBJECT_ID('tempdb..#LinkOrganOfStateUser') IS NOT NULL
    DROP TABLE #LinkOrganOfStateUser;

		select OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason INTO #LinkOrganOfStateUser
		from MultiLinkOrganOfStateUser where UserID = @UserId
		UNION
		select distinct OrganOfStateID,UserID,RoleID,OoSEmailMismatchReasonID, OoSEmailMismatchReason from [LinkOrganOfStateUser] where UserID = @UserId

		IF EXISTS(select * from UserRole  ur
				inner join LinkUserRole lur
				on ur.RoleID = lur.RoleID
				where lur.UserID = @UserId
				and ur.EventCode = 'OOS_REPORTING_USER')
		BEGIN
			SELECT
				DISTINCT D.SupplierSubClassificationID as Value 
			   ,D.[Name] as Name 
			FROM [dbo].[MDGovernmentType] A WITH(NOLOCK)
			INNER JOIN [dbo].[LinkIndicator] B ON [B].[GovernmentTypeID] = [A].[GovernmentTypeID]
			INNER JOIN [dbo].[MDSupplierClassification] C ON C.[SupplierClassificationID] = B.[SupplierClassificationID]
			AND C.[Code] IN ('05', '06')
			INNER JOIN [dbo].[MDSupplierSubClassification] D WITH(NOLOCK) ON D.[SupplierSubClassificationID] = B.[SupplierSubClassificationID]
			WHERE(
			
				A.[IsActive] = 1
				AND A.[EffectiveDate] < GETDATE()
				AND D.SupplierSubClassificationID in (select
													 DISTINCT D.SupplierSubClassificationID
													FROM [dbo].[MDGovernmentType] A WITH(NOLOCK)
													INNER JOIN [dbo].[LinkIndicator] B ON [B].[GovernmentTypeID] = [A].[GovernmentTypeID]
													INNER JOIN [dbo].[MDSupplierClassification] C ON C.[SupplierClassificationID] = B.[SupplierClassificationID]
													AND C.[Code] IN ('05', '06')
													INNER JOIN [dbo].[MDSupplierSubClassification] D WITH(NOLOCK) ON D.[SupplierSubClassificationID] = B.[SupplierSubClassificationID]
													inner join [#LinkOrganOfStateUser] l on l.OrganOfStateID = A.GovernmentTypeID
													WHERE
													A.[IsActive] = 1
													AND A.[EffectiveDate] < GETDATE()
													and l.UserID = @UserId))

			ORDER BY D.Name
		END
		ELSE
		BEGIN
			SELECT
				DISTINCT D.SupplierSubClassificationID as Value 
			   ,D.[Name] as Name 
			FROM [dbo].[MDGovernmentType] A WITH(NOLOCK)
			INNER JOIN [dbo].[LinkIndicator] B ON [B].[GovernmentTypeID] = [A].[GovernmentTypeID]
			INNER JOIN [dbo].[MDSupplierClassification] C ON C.[SupplierClassificationID] = B.[SupplierClassificationID]
			AND C.[Code] IN ('05', '06')
			INNER JOIN [dbo].[MDSupplierSubClassification] D WITH(NOLOCK) ON D.[SupplierSubClassificationID] = B.[SupplierSubClassificationID]
			WHERE(
			
				A.[IsActive] = 1
				AND A.[EffectiveDate] < GETDATE()
				AND D.SupplierSubClassificationID in (select
													 DISTINCT D.SupplierSubClassificationID
													FROM [dbo].[MDGovernmentType] A WITH(NOLOCK)
													INNER JOIN [dbo].[LinkIndicator] B ON [B].[GovernmentTypeID] = [A].[GovernmentTypeID]
													INNER JOIN [dbo].[MDSupplierClassification] C ON C.[SupplierClassificationID] = B.[SupplierClassificationID]
													AND C.[Code] IN ('05', '06')
													INNER JOIN [dbo].[MDSupplierSubClassification] D WITH(NOLOCK) ON D.[SupplierSubClassificationID] = B.[SupplierSubClassificationID]
													inner join [#LinkOrganOfStateUser] l on l.OrganOfStateID = A.GovernmentTypeID
													WHERE
													A.[IsActive] = 1
													AND A.[EffectiveDate] < GETDATE()
													and l.UserID = @UserId
													))
			ORDER BY D.Name
		END


END
GO

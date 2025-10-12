USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDOrganOfStateListHierarchy]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 04-04-2022
-- Description:	Get list of Organs of State for reporting User
-- Usage:		EXEC [dbo].[GetMDOrganOfStateListHierarchy]
-- =============================================
CREATE PROCEDURE [dbo].[GetMDOrganOfStateListHierarchy]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	    A.[GovernmentTypeID] [OrganOfStateID]
	   ,A.[Name] as 'OrganOfStateName' 
	   ,D.[Name] as 'SupplierSubClassificationName'
	   ,D.SupplierSubClassificationID
	   ,C.[Name] as 'SupplierClassificationName'
	   ,c.SupplierClassificationID
	   ,wfg.GroupName
	   ,wfg.WorkflowGroupId
	FROM [dbo].[MDGovernmentType] A WITH(NOLOCK)
	left join WorkflowGroup wfg on A.[GovernmentTypeID] = wfg.OrganOfStateId and wfg.RolesIds <> ''
	INNER JOIN [dbo].[LinkIndicator] B ON [B].[GovernmentTypeID] = [A].[GovernmentTypeID]
	INNER JOIN [dbo].[MDSupplierClassification] C ON C.[SupplierClassificationID] = B.[SupplierClassificationID]
	AND C.[Code] IN ('05', '06')
	INNER JOIN [dbo].[MDSupplierSubClassification] D WITH(NOLOCK) ON D.[SupplierSubClassificationID] = B.[SupplierSubClassificationID]
	WHERE
		A.[IsActive] = 1
		AND A.[EffectiveDate] < GETDATE()
		order by C.[Name] , D.[Name]
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOrganOfStateDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 19-02-2016
-- Description:	Get Organ of State Details
-- Usage:		EXEC [dbo].[GetOrganOfStateDetails] 1
-- =============================================
-------- Change History --------
-- Chnaged By:	Wickus Odendaal
-- Create date: 2016/06/28
-- Description:	Don't use table MDOrganOfState but rather MDGovernmentType
-- =============================================
CREATE PROCEDURE [dbo].[GetOrganOfStateDetails]
	@OrganOfStateID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	    [GovernmentTypeID]
	   ,[Code]
	   ,[Name]
	   ,[IsActive]
	   ,[EffectiveDate] 
	FROM [dbo].[MDGovernmentType]
	WHERE 
		[GovernmentTypeID] = @OrganOfStateID;

	--SELECT 
	--	 MDOOS.[OrganOfStateID]
	--	,IIF(MDOOS.ProvinceID IS NULL,MDOOS.[Name],CONCAT(MDOOS.[Name],' - ', MDP.Name)) [Name]
	--	,MDOOS.[Code]
	--	,MDOOS.[ProvinceID]
	--	,MDOOS.[PFMASchedule]
	--	,MDOOS.[IsActive]
	--	,MDOOS.[EffectiveDate]
	--FROM MDOrganOfState MDOOS WITH (NOLOCK)
	--LEFT JOIN MDProvince MDP WITH (NOLOCK) ON MDP.ProvinceID = MDOOS.ProvinceID
	--WHERE MDOOS.[OrganOfStateID] = @OrganOfStateID
END
GO

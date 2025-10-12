USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDOrganOfStateList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 19-02-2016
-- Description:	Get list of Organs of State
-- Usage:		EXEC [dbo].[GetMDOrganOfStateList]
-- =============================================
-------- Change History --------
-- Chnaged By:	Wickus Odendaal
-- Create date: 2016/06/28
-- Description:	Don't use table MDOrganOfState but rather MDGovernmentType and remove param @RoleID
-- =============================================
CREATE PROCEDURE [dbo].[GetMDOrganOfStateList]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
	    A.[GovernmentTypeID] [OrganOfStateID]
	   ,A.[Code]
	   ,A.[Name]
	   ,A.[IsActive]
	   ,A.[EffectiveDate] 
	FROM [dbo].[MDGovernmentType] A WITH(NOLOCK)
	INNER JOIN [dbo].[LinkIndicator] B ON [B].[GovernmentTypeID] = [A].[GovernmentTypeID]
	INNER JOIN [dbo].[MDSupplierClassification] C ON C.[SupplierClassificationID] = B.[SupplierClassificationID]
	AND C.[Code] IN ('05', '06')
	WHERE
		A.[IsActive] = 1
		AND A.[EffectiveDate] < GETDATE();
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OCPOGetMasterGovernmentType]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[OCPOGetMasterGovernmentType]

AS
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	SELECT		DISTINCT
				[MDGovernmentType].[GovernmentTypeID], 
				ISNULL([MDGovernmentType].[Code],'') [Code],
				ISNULL([MDGovernmentType].[Name],'') [Name],
				ISNULL([MDGovernmentType].[IsActive],'')[IsActive],
				ISNULL([MDGovernmentType].[EffectiveDate],'') [EffectiveDate]
				--ISNULL([MDGovernmentType].[OoSIDNumber],'') [OoSIDNumber]

		FROM [MDGovernmentType]

GO

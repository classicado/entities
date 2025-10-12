USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRequirementsIndicator]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-13
-- Description:	Get the Requirements Indicator data (Type of Config data)
-- Usage:		EXEC dbo.[GetMDRequirementsIndicator]
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRequirementsIndicator]
	 @SupplierClassificationID INT = 0
	,@SupplierSubClassificationID INT = 0
	,@GovernmentTypeID INT = 0
AS
BEGIN
	SET NOCOUNT ON;

	IF (@SupplierClassificationID = 0 AND @SupplierSubClassificationID = 0 AND @GovernmentTypeID = 0)
		BEGIN
    		SELECT
				 A.[LinkRequirementIndicatorID]
				,C.[SupplierClassificationID]
				,D.[SupplierSubClassificationID]
				,E.[GovernmentTypeID]
				,A.[SAIDNumber]
				,A.[ForeignIDNumber]
				,A.[ForeignPassportNumber]
				,A.[SACompanyOrCCRegNumber]
				,A.[ForeignCompanyRegNumber]
				,A.[InternationalSecuritiesIdentificationNumber]
				,A.[SATrustRegNumber]
				,A.[ForeignTrustRegNumber]
				,A.[InternalIdentificationNumber]
				,A.[PAYE] VATNumber
				,A.[IncomeTaxRefNumber]
				,COALESCE(A.[CIPCSuffix], '') [CIPCSuffix]
				,COALESCE(A.[WorkPermitNumber], 0) [WorkPermitNumber]
				,COALESCE(A.[CountryID], 0) [CountryID]
				,COALESCE(A.[IDTypeID], 0) [IDTypeID]
			FROM [dbo].[MDRequirementsIndicator] A WITH(NOLOCK)
			INNER JOIN [dbo].[LinkRequirementIndicator] B WITH(NOLOCK) ON A.[LinkRequirementIndicatorID] = B.[LinkRequirementIndicatorID]
			INNER JOIN [dbo].[MDSupplierClassification] C WITH(NOLOCK) ON B.[SupplierClassificationID] = C.[SupplierClassificationID] AND C.[IsActive] = 1
			INNER JOIN [dbo].[MDSupplierSubClassification] D WITH(NOLOCK) ON B.[SupplierSubClassificationID] = D.[SupplierSubClassificationID] AND D.[IsActive] = 1
			INNER JOIN [dbo].[MDGovernmentType] E WITH(NOLOCK) ON E.[GovernmentTypeID] = B.[GovernmentTypeID] AND E.[IsActive] = 1;
		END
	ELSE
		BEGIN
			DECLARE @SQL VARCHAR(MAX)
			SET @SQL = '
			SELECT
					A.[LinkRequirementIndicatorID]
				,C.[SupplierClassificationID]
				--,C.[Name] [SupplierClassification]
				,D.[SupplierSubClassificationID]
				--,D.[Name] [SupplierSubClassification]
				,E.[GovernmentTypeID]
				--,E.[Name] [GovernmentType]
				,A.[SAIDNumber]
				,A.[ForeignIDNumber]
				,A.[ForeignPassportNumber]
				,A.[SACompanyOrCCRegNumber]
				,A.[ForeignCompanyRegNumber]
				,A.[InternationalSecuritiesIdentificationNumber]
				,A.[SATrustRegNumber]
				,A.[ForeignTrustRegNumber]
				,A.[InternalIdentificationNumber]
				,A.[PAYE] VATNumber
				,A.[IncomeTaxRefNumber]
				,A.[IsBusinessRegistrationRequired]
				,A.[BusinessRegistrationNumber]
				,COALESCE(A.[CIPCSuffix], '''') [CIPCSuffix]
				,COALESCE(A.[WorkPermitNumber], 0) [WorkPermitNumber]
				,COALESCE(A.[CountryID], 0) [CountryID]
				,COALESCE(A.[IDTypeID], 0) [IDTypeID]
			FROM [dbo].[MDRequirementsIndicator] A
			INNER JOIN [dbo].[LinkRequirementIndicator] B WITH(NOLOCK) ON B.[LinkRequirementIndicatorID] = A.[LinkRequirementIndicatorID]
			INNER JOIN [dbo].[MDSupplierClassification] C WITH(NOLOCK) ON C.[SupplierClassificationID] = B.[SupplierClassificationID]'
			IF (@SupplierClassificationID <> 0)
				SET @SQL = @SQL + ' AND C.[SupplierClassificationID] = ' + CONVERT(VARCHAR(10), @SupplierClassificationID)
			ELSE
				SET @SQL = @SQL + ' AND C.[IsActive] = 1'
			SET @SQL = @SQL + '
			INNER JOIN [dbo].[MDSupplierSubClassification] D WITH(NOLOCK) ON B.[SupplierSubClassificationID] = D.[SupplierSubClassificationID]'
			IF (@SupplierSubClassificationID <> 0)
				SET @SQL = @SQL + ' AND D.[SupplierSubClassificationID] = ' + CONVERT(VARCHAR(10), @SupplierSubClassificationID)
			ELSE
				SET @SQL = @SQL + ' AND D.[IsActive] = 1'
			SET @SQL = @SQL +' 
			INNER JOIN [dbo].[MDGovernmentType] E WITH(NOLOCK) ON E.[GovernmentTypeID] = B.[GovernmentTypeID]';
			IF (@GovernmentTypeID <> 0)
				SET @SQL = @SQL + ' AND E.[GovernmentTypeID] = ' + CONVERT(VARCHAR(10), @GovernmentTypeID)
			ELSE
				SET @SQL = @SQL + ' AND E.[IsActive] = 1'
			
			SET @SQL = @SQL + ';'
			EXEC (@SQL);
		END
END

GO

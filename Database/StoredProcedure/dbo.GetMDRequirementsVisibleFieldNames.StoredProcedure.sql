USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRequirementsVisibleFieldNames]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-21
-- Description:	Response to check if multipal fields is required for front end
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRequirementsVisibleFieldNames]
	 @SupplierClassificationID INT
	,@SupplierSubClassificationID INT
	,@GovernmentTypeID INT
AS
BEGIN
	SET NOCOUNT ON;

	IF OBJECT_ID('tempdb..#VisibleFieldNames') IS NOT NULL
    DROP TABLE #VisibleFieldNames;

	SELECT   
		TBLPIVOT.Property, TBLPIVOT.Value INTO [#VisibleFieldNames]
	FROM    
	(SELECT
		 CONVERT(SQL_VARIANT,B.[SAIDNumber]) [SAIDNumber]
		,CONVERT(SQL_VARIANT,B.[ForeignIDNumber]) [ForeignIDNumber]
		,CONVERT(SQL_VARIANT,B.[ForeignPassportNumber]) [ForeignPassportNumber]
		,CONVERT(SQL_VARIANT,B.[SACompanyOrCCRegNumber]) [SACompanyOrCCRegNumber]
		,CONVERT(SQL_VARIANT,B.[ForeignCompanyRegNumber]) [ForeignCompanyRegNumber]
		,CONVERT(SQL_VARIANT,B.[SATrustRegNumber]) [SATrustRegNumber]
		,CONVERT(SQL_VARIANT,B.[ForeignTrustRegNumber]) [ForeignTrustRegNumber]
		,CONVERT(SQL_VARIANT,B.[InternalIdentificationNumber]) [InternalIdentificationNumber]
		,CONVERT(SQL_VARIANT,B.[WorkPermitNumber]) [WorkPermitNumber]
	FROM [dbo].[LinkRequirementIndicator] A WITH(NOLOCK)
	INNER JOIN [dbo].[MDRequirementsIndicator] B WITH(NOLOCK) ON b.[LinkRequirementIndicatorID] = A.[LinkRequirementIndicatorID]
	WHERE
		A.[SupplierClassificationID] = @SupplierClassificationID
		AND A.[SupplierSubClassificationID] = @SupplierSubClassificationID
		AND A.[GovernmentTypeID] = @GovernmentTypeID
	) A
	UNPIVOT (Value FOR Property IN (
	 [SAIDNumber]
	,[ForeignIDNumber]
	,[ForeignPassportNumber]
	,[SACompanyOrCCRegNumber]
	,[ForeignCompanyRegNumber]
	,[SATrustRegNumber]
	,[ForeignTrustRegNumber]
	,[InternalIdentificationNumber] 
	,[WorkPermitNumber]) ) TBLPIVOT;

	SELECT DISTINCT Property FROM #VisibleFieldNames WHERE [Value] = 1;

	DROP TABLE [#VisibleFieldNames];
END

GO

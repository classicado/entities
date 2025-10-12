USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRequirementsIndicatorAndOr]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-21
-- Description:	Response to check if multipal fields is required for front end
-- RORY: Updated to correct the and/or count
-- =============================================
CREATE PROCEDURE [dbo].[GetMDRequirementsIndicatorAndOr]
	 @SupplierClassificationID INT
	,@SupplierSubClassificationID INT
	,@GovernmentTypeID INT
	,@OutIsMultipalRequired BIT OUTPUT
AS
BEGIN
	DECLARE @Counted INT;
	DECLARE @RowCount INT;
	SET @Counted = 0;
	
	IF OBJECT_ID('tempdb..#RequirementsIndicatorAndOr') IS NOT NULL
    DROP TABLE #RequirementsIndicatorAndOr

	IF OBJECT_ID('tempdb..#RequirementsIndicatorAndOrRows') IS NOT NULL
    DROP TABLE #RequirementsIndicatorAndOrRows

	SELECT 
		 CONVERT(SQL_VARIANT,B.[SAIDNumber]) [SAIDNumber]
		,CONVERT(SQL_VARIANT,B.[ForeignIDNumber]) [ForeignIDNumber]
		,CONVERT(SQL_VARIANT,B.[ForeignPassportNumber]) [ForeignPassportNumber]
		,CONVERT(SQL_VARIANT,B.[SACompanyOrCCRegNumber]) [SACompanyOrCCRegNumber]
		,CONVERT(SQL_VARIANT,B.[ForeignCompanyRegNumber]) [ForeignCompanyRegNumber]
		,CONVERT(SQL_VARIANT,B.[SATrustRegNumber]) [SATrustRegNumber]
		,CONVERT(SQL_VARIANT,B.[ForeignTrustRegNumber]) [ForeignTrustRegNumber]
		,CONVERT(SQL_VARIANT,B.[InternalIdentificationNumber]) [InternalIdentificationNumber]
		,CONVERT(SQL_VARIANT,B.[WorkPermitNumber]) [WorkPermitNumber]
	INTO #RequirementsIndicatorAndOrRows
	FROM  [dbo].[LinkIndicator] A WITH(NOLOCK)
	INNER JOIN [dbo].[SystemRequirementsIndicator] B WITH(NOLOCK) ON B.[LinkIndicatorID] = A.[LinkIndicatorID]
	WHERE
		A.[SupplierClassificationID] = @SupplierClassificationID
		AND A.[SupplierSubClassificationID] = @SupplierSubClassificationID
		AND A.[GovernmentTypeID] = @GovernmentTypeID

	SET	@RowCount = (SELECT COUNT(*) FROM #RequirementsIndicatorAndOrRows) --Need to count the number of rows before the pivot, Needed to compare to the count to determine if and/or

	SELECT   
		TBLPIVOT.Property, TBLPIVOT.Value INTO [#RequirementsIndicatorAndOr]
	FROM    
	(
	SELECT * FROM #RequirementsIndicatorAndOrRows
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

	SET @Counted = (SELECT COUNT(1) FROM #RequirementsIndicatorAndOr WHERE [Value] = 1);

	DROP TABLE [#RequirementsIndicatorAndOr];
	DROP TABLE [#RequirementsIndicatorAndOrRows]

	IF (@Counted) > @RowCount
		SET @OutIsMultipalRequired = 1;
	ELSE
		SET @OutIsMultipalRequired = 0;
END

GO

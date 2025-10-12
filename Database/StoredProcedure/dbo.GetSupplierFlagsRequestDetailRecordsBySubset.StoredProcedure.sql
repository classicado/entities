USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierFlagsRequestDetailRecordsBySubset]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetSupplierFlagsRequestDetailRecordsBySubset]
(
	@RequestID Int,
	@SubsetTypeID Int,
	@RequestActionID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SELECT
		R.RequestID,
		RD.RequestDetailID,
		RSF.RequestSupplierFlagID,
		RD.[RequestStateID] [SubsetStateID]
	FROM
		Request R
		INNER JOIN RequestDetail RD
			ON RD.RequestID = R.RequestID
			AND RD.RequestDetailActionID = @RequestActionID
		INNER JOIN LinkRequestSupplierFlag LRSF
			ON LRSF.RequestDetailID = RD.RequestDetailID
		INNER JOIN RequestSupplierFlag RSF
			ON RSF.RequestSupplierFlagID = LRSF.RequestSupplierFlagID
			AND RSF.SubsetID = @SubsetTypeID
	WHERE
		R.RequestID = @RequestID 
END
GO

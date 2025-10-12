USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOwnershipNonNaturalList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetOwnershipNonNaturalList]
(
	@RequestSupplierIdentificationID Int,
	@MasterSupplierIdentificationID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    CREATE TABLE #OwnershipNonNaturalList
	(
		RequestOwnershipNonNaturalID Int null,
		MasterOwnershipNonNaturalID Int null,
		RequestDetailID Int NUll,
		RequestStatus Varchar(500) null,
		LegalName Varchar(500) null,
		TradingName Varchar(50) null,
		SharesInterestPercentage numeric(18,2) null,
		IsActive Bit null,
		CreatedUserID Int null,
		CreatedDate Datetime null,
		EditUserID Int null,
		EditDate Datetime null,
		SupplierNumber Varchar(11) null,
		IsSupplierActive Varchar(10) null
	)

	INSERT INTO #OwnershipNonNaturalList
	select
		A.RequestOwnershipNonNaturalID
		,A.MasterOwnershipNonNaturalID
		,C.RequestDetailID
		,D.Name
		,A.LegalName
		,A.TradingName
		,A.SharesInterestPercentage
		,A.IsActive
		,A.CreatedUserID
		,A.CreatedDate
		,A.EditUserID
		,A.EditDate
		,A.SupplierNumber
		,(select IsActive from MasterSupplierIdentification where SupplierNumber = A.SupplierNumber)
	FROM
		RequestOwnershipNonNatural A
		INNER JOIN LinkRequestOwnershipNonNatural B
			ON A.RequestOwnershipNonNaturalID = B.RequestOwnershipNonNaturalID
		INNER JOIN RequestDetail C
			ON C.RequestDetailID = B.RequestDetailID
		INNER JOIN [dbo].[MDRequestState] D
			ON D.[RequestStateID] = C.[RequestStateID]
		INNER JOIN LinkRequestSupplierOwnershipNonNatural E
			ON E.RequestOwnershipNonNaturalID = A.RequestOwnershipNonNaturalID
			AND E.RequestSupplierIdentificationID = @RequestSupplierIdentificationID AND @RequestSupplierIdentificationID > 0

	INSERT INTO #OwnershipNonNaturalList
	select
		0
		,A.MasterOwnershipNonNaturalID
		,0
		,iif(A.[IsActive] = 1, 'Active', 'Inactive' ) [RequestStatus]
		,A.LegalName
		,A.TradingName
		,A.SharesInterestPercentage
		,A.IsActive
		,A.CreatedUserID
		,A.CreatedDate
		,A.EditUserID
		,A.EditDate
		,A.SupplierNumber
		,(select IsActive from MasterSupplierIdentification where SupplierNumber = a.SupplierNumber)
	FROM
		MasterOwnershipNonNatural A
		INNER JOIN LinkMasterSupplierOwnershipNonNatural E
			ON E.MasterOwnershipNonNaturalID = A.MasterOwnershipNonNaturalID
			AND E.MasterSupplierIdentificationID = @MasterSupplierIdentificationID AND @MasterSupplierIdentificationID > 0
	WHERE
		A.MasterOwnershipNonNaturalID NOT IN (SELECT MasterOwnershipNonNaturalID FROM #OwnershipNonNaturalList)

	Select * from #OwnershipNonNaturalList
END
GO

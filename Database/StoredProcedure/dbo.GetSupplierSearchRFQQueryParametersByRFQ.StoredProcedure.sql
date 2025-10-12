USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierSearchRFQQueryParametersByRFQ]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierSearchRFQQueryParametersByRFQ]
(
	@RFQID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SELECT
		SupplierSearchRFQQueryParametersID
		,RFQID
		,SupplierName
		,SupplierCommodity
		,SupplierLocation
		,SelectedLocationID
		,SelectedLocationType
		,SelectedCommodityID
		,SelectedCommodityType
		,SelectedSupplierID
		,SelectedSupplierTaxStatus
		,SelectedSupplierLocalAddress
		,SelectedSupplierLocalPreferredAddress		
		,SelectedSupplierBBBEELevel
		,SelectedRestrictedSupplier
		,CheckedCommodities
		,CheckedLocations
		,SelectedSortType
		,ShowNumberofResults
		,ShowFilter
		,ShowCommodityFilters
		,ShowLocationFilters
		,HasValidBankAccount
		,HasYouth
		,HasDisabled
		,HasMilitaryVets
		,HasWomen
		,HasCooperative
		,HasLivingAreaInRTU
		,EntTypeEME
		,EntTypeQSE
		,EntTypeGE
		,SelectedBeeStatusLevel
		,SelectedBeeStatusLevelDescription
		,SelectedPPPFADemographicOperator
		,SelectedPPPFACriteria
		,ShowHasLivingAreaInRTU
		,SearchClick
		,ISNULL(Ownership51Perc, 0) AS Ownership51Perc
		,SelectedAccBodies
		,ISNULL(AccPotentiallyEmerging, 0) AS AccPotentiallyEmerging
		,SelectedAccOperator
		,UserSearchResultsLimit
		,ExcludeSuppliersInvited
		,ExcludeSuppliersAwarded
		,ExcludeSuppliersIssuedAPurchaseOrder
		,ExcludeSuppliersSelectedPeriod
		,ExcludeSuppliersInvitedByThisOoSID	
		,Ownership51PercNotDesignate
	FROM
		[SupplierSearchRFQQueryParameters]
	WHERE
		RFQID = @RFQID
END
GO

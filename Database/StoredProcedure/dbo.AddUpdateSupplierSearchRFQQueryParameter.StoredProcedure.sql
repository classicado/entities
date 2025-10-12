USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierSearchRFQQueryParameter]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSupplierSearchRFQQueryParameter]
(
	@SupplierSearchRFQQueryParametersID Int,
	@RFQID Int,
	@SupplierName Varchar(500),
	@SupplierCommodity Varchar(500),
	@SupplierLocation Varchar(500),
	@SelectedLocationID Int,
	@SelectedLocationType Varchar(500),
	@SelectedCommodityID Int,
	@SelectedCommodityType Varchar(500),
	@SelectedSupplierID int,
	@SelectedSupplierTaxStatus bit,
	@SelectedSupplierLocalAddress bit,
	@SelectedSupplierLocalPreferredAddress bit,
	@SelectedSupplierBBBEELevel Varchar(500),
	@SelectedRestrictedSupplier Bit,
	@CheckedCommodities Varchar(max),
	@CheckedLocations Varchar(max),
	@SelectedSortType Varchar(50),
	@ShowNumberofResults Varchar(50),
	@ShowFilter bit,
	@ShowCommodityFilters Bit,
	@ShowLocationFilters bit,
	@HasValidBankAccount bit,
	@HasYouth Bit,
	@HasDisabled bit,
	@HasMilitaryVets bit,
	@HasWomen bit,
	@HasCooperative bit,
	@HasLivingAreaInRTU bit,
	@EntTypeEME bit,
	@EntTypeQSE bit,
	@EntTypeGE bit,
	@SelectedBeeStatusLevel varchar(50),
	@SelectedBeeStatusLevelDescription varchar(50),
	@SelectedPPPFADemographicOperator varchar(50),
	@SelectedPPPFACriteria varchar(50),
	@ShowHasLivingAreaInRTU bit = null,
	@SearchClick bit,
	@SupplierSearchRFQQueryParametersIDOut Int Output,
	@Ownership51Perc Bit,
	@Ownership51PercAtleast Bit,
	@AccPotentiallyEmerging Bit,
	@SelectedAccBodies Varchar(max),
	@SelectedAccOperator Varchar(50),
	@UserSearchResultsLimit Int,
	@ExcludeSuppliersInvited Bit,
	@ExcludeSuppliersAwarded Bit,
	@ExcludeSuppliersIssuedAPurchaseOrder Bit,
	@ExcludeSuppliersSelectedPeriod Varchar(20),
	@ExcludeSuppliersInvitedByThisOoSID int 
)
AS
BEGIN
	SET NOCOUNT ON;

    if(@SupplierSearchRFQQueryParametersID = 0)
	BEGIN
		INSERT INTO [dbo].[SupplierSearchRFQQueryParameters]
			   ([RFQID]
			   ,[SupplierName]
			   ,[SupplierCommodity]
			   ,[SupplierLocation]
			   ,[SelectedLocationID]
			   ,[SelectedLocationType]
			   ,[SelectedCommodityID]
			   ,[SelectedCommodityType]
			   ,[SelectedSupplierID]
			   ,[SelectedSupplierTaxStatus]
			   ,[SelectedSupplierLocalAddress]
			   ,[SelectedSupplierLocalPreferredAddress]
			   ,[SelectedSupplierBBBEELevel]
			   ,[SelectedRestrictedSupplier]
			   ,[CheckedCommodities]
			   ,[CheckedLocations]
			   ,[SelectedSortType]
			   ,[ShowNumberofResults]
			   ,[ShowFilter]
			   ,[ShowCommodityFilters]
			   ,[ShowLocationFilters]
			   ,[HasValidBankAccount]
			   ,[HasYouth]
			   ,[HasDisabled]
			   ,[HasMilitaryVets]
			   ,[HasWomen]
			   ,[HasCooperative]
			   ,[HasLivingAreaInRTU]
			   ,[EntTypeEME]
			   ,[EntTypeQSE]
			   ,[EntTypeGE]
			   ,[SelectedBeeStatusLevel]
			   ,[SelectedBeeStatusLevelDescription]
			   ,[SelectedPPPFADemographicOperator]
			   ,[SelectedPPPFACriteria]
			   ,[ShowHasLivingAreaInRTU]
			   ,[SearchClick]
			   ,[Ownership51Perc]
			   ,[Ownership51PercNotDesignate]
			   ,[AccPotentiallyEmerging]
			   ,[SelectedAccBodies]
			   ,[SelectedAccOperator]
			   ,UserSearchResultsLimit
				,ExcludeSuppliersInvited
				,ExcludeSuppliersAwarded
				,ExcludeSuppliersIssuedAPurchaseOrder
				,ExcludeSuppliersSelectedPeriod
				,ExcludeSuppliersInvitedByThisOoSID
			   )
		 VALUES
			   (@RFQID
			   ,@SupplierName
			   ,@SupplierCommodity
			   ,@SupplierLocation
			   ,@SelectedLocationID
			   ,@SelectedLocationType
			   ,@SelectedCommodityID
			   ,@SelectedCommodityType
			   ,@SelectedSupplierID
			   ,@SelectedSupplierTaxStatus
			   ,@SelectedSupplierLocalAddress
			   ,@SelectedSupplierLocalPreferredAddress			   
			   ,@SelectedSupplierBBBEELevel
			   ,@SelectedRestrictedSupplier
			   ,@CheckedCommodities
			   ,@CheckedLocations
			   ,@SelectedSortType
			   ,@ShowNumberofResults
			   ,@ShowFilter
			   ,@ShowCommodityFilters
			   ,@ShowLocationFilters
			   ,@HasValidBankAccount
			   ,@HasYouth
			   ,@HasDisabled
			   ,@HasMilitaryVets
			   ,@HasWomen
			   ,@HasCooperative
			   ,@HasLivingAreaInRTU
			   ,@EntTypeEME
			   ,@EntTypeQSE
			   ,@EntTypeGE
			   ,@SelectedBeeStatusLevel
			   ,@SelectedBeeStatusLevelDescription
			   ,@SelectedPPPFADemographicOperator
			   ,@SelectedPPPFACriteria
			   ,@ShowHasLivingAreaInRTU
			   ,@SearchClick
			   ,@Ownership51Perc
			   ,@Ownership51PercAtleast
			   ,@AccPotentiallyEmerging
			   ,@SelectedAccBodies
			   ,@SelectedAccOperator
			   ,@UserSearchResultsLimit 
				,@ExcludeSuppliersInvited
				,@ExcludeSuppliersAwarded
				,@ExcludeSuppliersIssuedAPurchaseOrder
				,@ExcludeSuppliersSelectedPeriod
				,@ExcludeSuppliersInvitedByThisOoSID
			   )

		SET @SupplierSearchRFQQueryParametersIDOut = SCOPE_IDENTITY()
	END ELSE
	BEGIN
		UPDATE [dbo].[SupplierSearchRFQQueryParameters]
		   SET [RFQID] = @RFQID
			  ,[SupplierName] = @SupplierName
			  ,[SupplierCommodity] = @SupplierCommodity
			  ,[SupplierLocation] = @SupplierLocation
			  ,[SelectedLocationID] = @SelectedLocationID
			  ,[SelectedLocationType] = @SelectedLocationType
			  ,[SelectedCommodityID] = @SelectedCommodityID
			  ,[SelectedCommodityType] = @SelectedCommodityType
			  ,[SelectedSupplierID] = @SelectedSupplierID
			  ,[SelectedSupplierTaxStatus] = @SelectedSupplierTaxStatus
			  ,[SelectedSupplierLocalAddress] = @SelectedSupplierLocalAddress
			  ,[SelectedSupplierLocalPreferredAddress] = @SelectedSupplierLocalPreferredAddress			  
			  ,[SelectedSupplierBBBEELevel] = @SelectedSupplierBBBEELevel
			  ,[SelectedRestrictedSupplier] = @SelectedRestrictedSupplier
			  ,[CheckedCommodities] = @CheckedCommodities
			  ,[CheckedLocations] = @CheckedLocations
			  ,[SelectedSortType] = @SelectedSortType
			  ,[ShowNumberofResults] = @ShowNumberofResults
			  ,[ShowFilter] = @ShowFilter
			  ,[ShowCommodityFilters] = @ShowCommodityFilters
			  ,[ShowLocationFilters] = @ShowLocationFilters
			  ,[HasValidBankAccount] = @HasValidBankAccount
			  ,[HasYouth] = @HasYouth
			  ,[HasDisabled] = @HasDisabled
			  ,[HasMilitaryVets] = @HasMilitaryVets
			  ,[HasWomen] = @HasWomen
			  ,[HasCooperative] = @HasCooperative
			  ,[HasLivingAreaInRTU] = @HasLivingAreaInRTU
			  ,[EntTypeEME] = @EntTypeEME
			  ,[EntTypeQSE] = @EntTypeQSE
			  ,[EntTypeGE] = @EntTypeGE
			  ,[SelectedBeeStatusLevel] = @SelectedBeeStatusLevel
			  ,[SelectedBeeStatusLevelDescription] = @SelectedBeeStatusLevelDescription
			  ,[SelectedPPPFADemographicOperator] = @SelectedPPPFADemographicOperator
			  ,[SelectedPPPFACriteria] = @SelectedPPPFACriteria
			  ,[ShowHasLivingAreaInRTU] = @ShowHasLivingAreaInRTU
			  ,[SearchClick] = @SearchClick
			  ,[Ownership51Perc] = @Ownership51Perc
			  ,[Ownership51PercNotDesignate] = @Ownership51PercAtleast
			  ,[AccPotentiallyEmerging] = @AccPotentiallyEmerging
			  ,[SelectedAccBodies] = @SelectedAccBodies
			  ,[SelectedAccOperator] = @SelectedAccOperator
			  ,UserSearchResultsLimit = @UserSearchResultsLimit
				,ExcludeSuppliersInvited = @ExcludeSuppliersInvited
				,ExcludeSuppliersAwarded = @ExcludeSuppliersAwarded
				,ExcludeSuppliersIssuedAPurchaseOrder = @ExcludeSuppliersIssuedAPurchaseOrder
				,ExcludeSuppliersSelectedPeriod = @ExcludeSuppliersSelectedPeriod
				,ExcludeSuppliersInvitedByThisOoSID = @ExcludeSuppliersInvitedByThisOoSID
							  
 		 WHERE
			SupplierSearchRFQQueryParametersID = @SupplierSearchRFQQueryParametersID

			SET @SupplierSearchRFQQueryParametersIDOut = @SupplierSearchRFQQueryParametersID
	END
END
GO

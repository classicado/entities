USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierSearchFavouriteQueryParameter]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSupplierSearchFavouriteQueryParameter]
(
	@SupplierSearchFavouriteQueryParametersID Int,
	@SupplierSearchFavouriteID Int,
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
	@ShowHasLivingAreaInRTU bit,
	@SearchClick bit,
	@SupplierSearchFavouriteQueryParametersIDOut Int Output,
	@Ownership51Perc Bit,
	@Ownership51PercAtleast Bit,
	@AccPotentiallyEmerging Bit,
	@SelectedAccBodies Varchar(max),
	@SelectedAccOperator Varchar(50),
	@UserSearchResultsLimit Int
)
AS
BEGIN
	SET NOCOUNT ON;

    if(@SupplierSearchFavouriteQueryParametersID = 0)
	BEGIN
		INSERT INTO [dbo].[SupplierSearchFavouriteQueryParameters]
			   ([SupplierSearchFavouriteID]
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
			   ,[AccPotentiallyEmerging]
			   ,[SelectedAccBodies]
			   ,[SelectedAccOperator]
			   ,UserSearchResultsLimit
			   ,[Ownership51PercNotDesignate])
		 VALUES
			   (@SupplierSearchFavouriteID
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
			   ,@AccPotentiallyEmerging
			   ,@SelectedAccBodies
			   ,@SelectedAccOperator
			   ,@UserSearchResultsLimit
			   ,@Ownership51PercAtleast)

		SET @SupplierSearchFavouriteQueryParametersIDOut = SCOPE_IDENTITY()
	END ELSE
	BEGIN
		UPDATE [dbo].[SupplierSearchFavouriteQueryParameters]
		   SET [SupplierSearchFavouriteID] = @SupplierSearchFavouriteID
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
			  ,[SelectedSupplierLocalPreferredAddress] =@SelectedSupplierLocalPreferredAddress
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
			  ,[AccPotentiallyEmerging] = @AccPotentiallyEmerging
			  ,[SelectedAccBodies] = @SelectedAccBodies
			  ,[SelectedAccOperator] = @SelectedAccOperator
			  ,UserSearchResultsLimit = @UserSearchResultsLimit
			  ,[Ownership51PercNotDesignate] = @Ownership51PercAtleast
 		 WHERE
			SupplierSearchFavouriteQueryParametersID = @SupplierSearchFavouriteQueryParametersID

			SET @SupplierSearchFavouriteQueryParametersIDOut = @SupplierSearchFavouriteQueryParametersID
	END
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierSearchFavouriteQueryParameters]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierSearchFavouriteQueryParameters](
	[SupplierSearchFavouriteQueryParametersID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[SupplierSearchFavouriteID] [int] NOT NULL,
	[SupplierName] [varchar](500) NULL,
	[SupplierCommodity] [varchar](500) NULL,
	[SupplierLocation] [varchar](500) NULL,
	[SelectedLocationID] [int] NULL,
	[SelectedLocationType] [varchar](500) NULL,
	[SelectedCommodityID] [int] NULL,
	[SelectedCommodityType] [varchar](500) NULL,
	[SelectedSupplierID] [int] NULL,
	[SelectedSupplierTaxStatus] [bit] NULL,
	[SelectedSupplierLocalAddress] [bit] NULL,
	[SelectedSupplierBBBEELevel] [varchar](500) NULL,
	[SelectedRestrictedSupplier] [bit] NULL,
	[CheckedCommodities] [varchar](max) NULL,
	[CheckedLocations] [varchar](max) NULL,
	[SelectedSortType] [varchar](50) NULL,
	[ShowNumberofResults] [varchar](50) NULL,
	[ShowFilter] [bit] NULL,
	[ShowCommodityFilters] [bit] NULL,
	[ShowLocationFilters] [bit] NULL,
	[HasValidBankAccount] [bit] NULL,
	[HasYouth] [bit] NULL,
	[HasDisabled] [bit] NULL,
	[HasMilitaryVets] [bit] NULL,
	[HasWomen] [bit] NULL,
	[HasCooperative] [bit] NULL,
	[HasLivingAreaInRTU] [bit] NULL,
	[EntTypeEME] [bit] NULL,
	[EntTypeQSE] [bit] NULL,
	[EntTypeGE] [bit] NULL,
	[SelectedBeeStatusLevel] [varchar](50) NULL,
	[SelectedBeeStatusLevelDescription] [varchar](50) NULL,
	[SelectedPPPFADemographicOperator] [varchar](50) NULL,
	[SelectedPPPFACriteria] [varchar](50) NULL,
	[ShowHasLivingAreaInRTU] [bit] NULL,
	[SearchClick] [bit] NULL,
	[Ownership51Perc] [bit] NULL,
	[AccPotentiallyEmerging] [bit] NULL,
	[SelectedAccBodies] [varchar](max) NULL,
	[SelectedAccOperator] [varchar](50) NULL,
	[UserSearchResultsLimit] [int] NULL,
	[SelectedSupplierLocalPreferredAddress] [bit] NULL,
	[Ownership51PercNotDesignate] [bit] NULL,
 CONSTRAINT [PK_SupplierSearchFavouriteQueryParameters] PRIMARY KEY CLUSTERED 
(
	[SupplierSearchFavouriteQueryParametersID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
ALTER TABLE [dbo].[SupplierSearchFavouriteQueryParameters]  WITH CHECK ADD  CONSTRAINT [FK_SupplierSearchFavouriteQueryParameters_SupplierSearchFavourites] FOREIGN KEY([SupplierSearchFavouriteID])
REFERENCES [dbo].[SupplierSearchFavourites] ([SupplierSearchFavouriteID])
GO
ALTER TABLE [dbo].[SupplierSearchFavouriteQueryParameters] CHECK CONSTRAINT [FK_SupplierSearchFavouriteQueryParameters_SupplierSearchFavourites]
GO

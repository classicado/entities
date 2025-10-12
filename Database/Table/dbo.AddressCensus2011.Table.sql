USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[AddressCensus2011]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AddressCensus2011](
	[CountryCode] [varchar](50) NULL,
	[CountryName] [varchar](50) NULL,
	[ProvinceCode] [varchar](50) NULL,
	[ProvinceName] [varchar](50) NULL,
	[DistrictCode] [varchar](50) NULL,
	[DistrictName] [varchar](50) NULL,
	[MunicipalityCode] [varchar](50) NULL,
	[MunicipalityName] [varchar](50) NULL,
	[CityCode] [varchar](50) NULL,
	[CityName] [varchar](50) NULL,
	[SuburbCode] [varchar](50) NULL,
	[SuburbName] [varchar](50) NULL,
	[WardCode] [varchar](50) NULL,
	[WardNumber] [varchar](50) NULL
) ON [PRIMARY]
GO

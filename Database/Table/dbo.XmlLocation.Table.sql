USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[XmlLocation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[XmlLocation](
	[CountryCode] [varchar](25) NOT NULL,
	[CountryName] [varchar](800) NOT NULL,
	[ProvinceCode] [varchar](25) NOT NULL,
	[ProvinceName] [varchar](800) NOT NULL,
	[DistrictCode] [varchar](25) NOT NULL,
	[DistrictName] [varchar](800) NOT NULL,
	[MunicipalityCode] [varchar](25) NOT NULL,
	[MunicipalityName] [varchar](800) NOT NULL,
	[CityCode] [varchar](25) NOT NULL,
	[CityName] [varchar](800) NOT NULL,
	[SuburbCode] [varchar](25) NOT NULL,
	[SuburbName] [varchar](800) NOT NULL,
	[wardCode] [varchar](25) NOT NULL,
	[WardID] [int] NOT NULL,
	[WardNumber] [int] NULL,
 CONSTRAINT [PK_XmlLocation] PRIMARY KEY CLUSTERED 
(
	[WardID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterAddress3]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterAddress3](
	[MasterAddressID] [int] NOT NULL,
	[AddressTypeID] [int] NOT NULL,
	[CountryID] [int] NOT NULL,
	[ProvinceID] [int] NULL,
	[MunicipalityID] [int] NULL,
	[SuburbID] [int] NULL,
	[SameAsPostal] [bit] NOT NULL,
	[SameAsDelivery] [bit] NOT NULL,
	[SameAsPhysical] [bit] NOT NULL,
	[SameAsPayment] [bit] NOT NULL,
	[IsPreferred] [bit] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[AddressLine1] [varchar](50) NULL,
	[AddressLine2] [varchar](250) NULL,
	[PostalCode] [varchar](4) NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[CityID] [int] NULL,
	[WardID] [int] NULL,
	[DistrictID] [int] NULL,
	[AddressSource] [varchar](255) NULL
) ON [PRIMARY]
GO

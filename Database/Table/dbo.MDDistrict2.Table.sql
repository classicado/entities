USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDDistrict2]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDDistrict2](
	[DistrictID] [int] NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[Code] [varchar](10) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[ProvinceID] [int] NULL
) ON [PRIMARY]
GO

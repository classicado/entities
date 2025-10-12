USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDSuburb2]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDSuburb2](
	[SuburbID] [int] NOT NULL,
	[Name] [varchar](100) NOT NULL,
	[Code] [varchar](10) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[CityID] [int] NULL,
	[Township] [bit] NULL,
	[Rural] [bit] NULL
) ON [PRIMARY]
GO

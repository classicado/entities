USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDWard2]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDWard2](
	[WardID] [int] NOT NULL,
	[Code] [varchar](15) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[SuburbID] [int] NULL,
	[WardCode] [varchar](14) NULL
) ON [PRIMARY]
GO

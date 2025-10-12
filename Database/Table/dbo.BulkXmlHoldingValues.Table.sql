USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[BulkXmlHoldingValues]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BulkXmlHoldingValues](
	[id] [int] NOT NULL,
	[cola] [int] NULL,
	[colb] [int] NULL,
	[RunDate] [datetime] NULL,
	[InputType] [varchar](10) NULL
) ON [PRIMARY]
GO

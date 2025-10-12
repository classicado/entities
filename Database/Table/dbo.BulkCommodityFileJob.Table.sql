USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[BulkCommodityFileJob]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BulkCommodityFileJob](
	[BulkCommodityFileJobID] [int] IDENTITY(1,1) NOT NULL,
	[StartTime] [datetime] NULL,
	[EndTime] [datetime] NULL,
	[Trigger] [varchar](30) NULL,
	[TotalSuppliersCount] [int] NULL,
	[Status] [varchar](50) NULL,
	[ErrorMessage] [varchar](500) NULL,
	[CreatedDate] [datetime] NULL,
	[BatchSize] [int] NULL,
 CONSTRAINT [PK_BulkCommodityFileJob] PRIMARY KEY CLUSTERED 
(
	[BulkCommodityFileJobID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[BulkCommodityFile]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BulkCommodityFile](
	[BulkCommodityFileID] [int] IDENTITY(1,1) NOT NULL,
	[FileName] [varchar](30) NULL,
	[FileNumber] [int] NOT NULL,
	[Version] [int] NOT NULL,
	[BulkType] [varchar](10) NULL,
	[ReturnCommodities] [bit] NOT NULL,
	[XMLFileSize] [varchar](10) NULL,
	[ZipFileSize] [varchar](10) NULL,
	[IsFileCreated] [bit] NOT NULL,
	[IsFileMovedToDestination] [bit] NOT NULL,
	[IsArchived] [bit] NOT NULL,
	[SupplierCount] [varchar](20) NULL,
	[WriteDuration] [varchar](30) NULL,
	[CompressionDuration] [varchar](30) NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[BulkCommodityFileJobID] [int] NULL,
	[BatchNumber] [int] NULL,
 CONSTRAINT [PK_BulkCommodityFile] PRIMARY KEY CLUSTERED 
(
	[BulkCommodityFileID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[BulkCommodityFile] ADD  DEFAULT ((0)) FOR [ReturnCommodities]
GO
ALTER TABLE [dbo].[BulkCommodityFile] ADD  DEFAULT ((0)) FOR [IsFileCreated]
GO
ALTER TABLE [dbo].[BulkCommodityFile] ADD  DEFAULT ((0)) FOR [IsFileMovedToDestination]
GO
ALTER TABLE [dbo].[BulkCommodityFile] ADD  DEFAULT ((0)) FOR [IsArchived]
GO
ALTER TABLE [dbo].[BulkCommodityFile]  WITH CHECK ADD  CONSTRAINT [FK_BulkCommodityFile_BulkCommodityFileJob] FOREIGN KEY([BulkCommodityFileJobID])
REFERENCES [dbo].[BulkCommodityFileJob] ([BulkCommodityFileJobID])
GO
ALTER TABLE [dbo].[BulkCommodityFile] CHECK CONSTRAINT [FK_BulkCommodityFile_BulkCommodityFileJob]
GO

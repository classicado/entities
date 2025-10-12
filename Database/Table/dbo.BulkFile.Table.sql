USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[BulkFile]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BulkFile](
	[BulkFileID] [int] IDENTITY(1,1) NOT NULL,
	[FileName] [varchar](30) NULL,
	[FileNumber] [int] NOT NULL,
	[Version] [int] NOT NULL,
	[BulkType] [varchar](10) NULL,
	[ReturnContacts] [bit] NOT NULL,
	[ReturnAddresses] [bit] NOT NULL,
	[ReturnBankAccounts] [bit] NOT NULL,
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
	[BulkFileJobID] [int] NULL,
	[BatchNumber] [int] NULL,
 CONSTRAINT [PK_BulkFile] PRIMARY KEY CLUSTERED 
(
	[BulkFileID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[BulkFile] ADD  DEFAULT ((0)) FOR [ReturnContacts]
GO
ALTER TABLE [dbo].[BulkFile] ADD  DEFAULT ((0)) FOR [ReturnAddresses]
GO
ALTER TABLE [dbo].[BulkFile] ADD  DEFAULT ((0)) FOR [ReturnBankAccounts]
GO
ALTER TABLE [dbo].[BulkFile] ADD  DEFAULT ((0)) FOR [ReturnCommodities]
GO
ALTER TABLE [dbo].[BulkFile] ADD  DEFAULT ((0)) FOR [IsFileCreated]
GO
ALTER TABLE [dbo].[BulkFile] ADD  DEFAULT ((0)) FOR [IsFileMovedToDestination]
GO
ALTER TABLE [dbo].[BulkFile] ADD  DEFAULT ((0)) FOR [IsArchived]
GO
ALTER TABLE [dbo].[BulkFile]  WITH CHECK ADD  CONSTRAINT [FK_BulkFile_BulkFileJob] FOREIGN KEY([BulkFileJobID])
REFERENCES [dbo].[BulkFileJob] ([BulkFileJobID])
GO
ALTER TABLE [dbo].[BulkFile] CHECK CONSTRAINT [FK_BulkFile_BulkFileJob]
GO

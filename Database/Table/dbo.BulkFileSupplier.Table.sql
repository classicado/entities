USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[BulkFileSupplier]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BulkFileSupplier](
	[BulkFileSupplierID] [int] IDENTITY(1,1) NOT NULL,
	[BulkFileID] [int] NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierNumber] [varchar](11) NULL,
	[SupplierEditDate] [datetime] NULL,
 CONSTRAINT [PK_BulkFileSupplier] PRIMARY KEY CLUSTERED 
(
	[BulkFileSupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[BulkFileSupplier]  WITH CHECK ADD  CONSTRAINT [FK_BulkFileSupplier_BulkFile] FOREIGN KEY([BulkFileID])
REFERENCES [dbo].[BulkFile] ([BulkFileID])
GO
ALTER TABLE [dbo].[BulkFileSupplier] CHECK CONSTRAINT [FK_BulkFileSupplier_BulkFile]
GO

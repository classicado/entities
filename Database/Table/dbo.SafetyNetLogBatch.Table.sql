USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SafetyNetLogBatch]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SafetyNetLogBatch](
	[LogID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[BatchNumber] [int] NOT NULL,
	[BatchDate] [datetime] NOT NULL,
	[RecordCount] [int] NOT NULL,
	[FileName] [varchar](500) NOT NULL,
	[UploadDownload] [varchar](50) NOT NULL,
	[IsComplete] [bit] NOT NULL,
	[Message] [varchar](500) NOT NULL,
	[InterfaceFileVersion] [varchar](10) NULL,
	[SourceSystem] [varchar](10) NULL,
 CONSTRAINT [PK_SafetyNetLogBatch] PRIMARY KEY CLUSTERED 
(
	[LogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IX_SafetyNetLogBatch_BatchDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_SafetyNetLogBatch_BatchDate] ON [dbo].[SafetyNetLogBatch]
(
	[BatchDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_SafetyNetLogBatch_BatchNumber_BatchDate_FileName_UploadDownload]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_SafetyNetLogBatch_BatchNumber_BatchDate_FileName_UploadDownload] ON [dbo].[SafetyNetLogBatch]
(
	[BatchNumber] ASC,
	[BatchDate] ASC,
	[FileName] ASC,
	[UploadDownload] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_SafetyNetLogBatch_UploadDownload_BatchDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_SafetyNetLogBatch_UploadDownload_BatchDate] ON [dbo].[SafetyNetLogBatch]
(
	[UploadDownload] ASC,
	[BatchDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

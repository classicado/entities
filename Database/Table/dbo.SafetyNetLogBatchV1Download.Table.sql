USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SafetyNetLogBatchV1Download]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SafetyNetLogBatchV1Download](
	[SafetyNetLogBatchV1DownloadID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[LogID] [int] NOT NULL,
	[SupplierNumber] [varchar](max) NOT NULL,
	[MasterBankID] [int] NOT NULL,
	[Verified] [bit] NOT NULL,
	[ReasonCode] [varchar](max) NULL,
 CONSTRAINT [PK_SafetyNetLogBatchV1Download] PRIMARY KEY CLUSTERED 
(
	[SafetyNetLogBatchV1DownloadID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

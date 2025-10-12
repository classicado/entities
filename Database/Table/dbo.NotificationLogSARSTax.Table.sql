USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[NotificationLogSARSTax]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NotificationLogSARSTax](
	[Id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[CreateDate] [date] NOT NULL,
	[TaxClearanceCertificateNumber] [varchar](22) NULL,
	[EmailAddress] [varchar](255) NULL,
	[NotificationType] [varchar](255) NULL,
	[IsProcessed] [bit] NULL,
	[ProcessedDate] [date] NULL,
	[SupplierNumber] [varchar](11) NOT NULL,
	[LegalName] [varchar](255) NULL,
	[MessageBody] [varchar](max) NULL,
 CONSTRAINT [PK_NotificationDate] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

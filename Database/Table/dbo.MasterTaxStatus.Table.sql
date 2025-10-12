USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterTaxStatus]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterTaxStatus](
	[MasterTaxStatusID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[TaxClearanceCertificateExpiryDate] [date] NULL,
	[IsValidCertificate] [bit] NULL,
	[ValidationResponse] [varchar](max) NULL,
	[IsNewTaxPayer] [bit] NULL,
 CONSTRAINT [PK_MasterTaxStatus] PRIMARY KEY CLUSTERED 
(
	[MasterTaxStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterTaxStatus_MasterTaxStatusID_Covering]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterTaxStatus_MasterTaxStatusID_Covering] ON [dbo].[MasterTaxStatus]
(
	[MasterTaxStatusID] ASC
)
INCLUDE([TaxClearanceCertificateExpiryDate],[IsValidCertificate],[ValidationResponse],[IsNewTaxPayer]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

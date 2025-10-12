USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterTax]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterTax](
	[MasterTaxID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[TaxClearanceExemptionReasonID] [int] NULL,
	[IncomeTaxNumber] [varchar](50) NULL,
	[VATNumber] [varchar](50) NULL,
	[PAYENumber] [varchar](50) NULL,
	[IsTaxClearanceExemption] [bit] NULL,
	[IsRegistered] [bit] NULL,
	[IsTaxDeclarationAccepted] [bit] NULL,
	[LastValidationDate] [smalldatetime] NULL,
	[NextValidationDate] [smalldatetime] NULL,
	[TaxClearanceCertificateExpiryDate] [date] NULL,
	[TaxClearanceCertificateNumber] [varchar](22) NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[IsValidCertificate] [bit] NULL,
	[IsNotify] [bit] NULL,
	[ValidationResponse] [varchar](max) NULL,
	[IncomeTaxStatusID] [int] NULL,
	[PAYEStatusID] [int] NULL,
	[VATStatusID] [int] NULL,
	[IsVATVendor] [bit] NOT NULL,
	[TaxPinNumber] [varchar](100) NULL,
	[IsNewTaxPayer] [bit] NULL,
 CONSTRAINT [PK_TaxMaster] PRIMARY KEY CLUSTERED 
(
	[MasterTaxID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterTax_LastValidationDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterTax_LastValidationDate] ON [dbo].[MasterTax]
(
	[LastValidationDate] ASC
)
INCLUDE([IsValidCertificate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterTax_IsRegistered_IsActive_IsValidCertificate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterTax_IsRegistered_IsActive_IsValidCertificate] ON [dbo].[MasterTax]
(
	[IsRegistered] ASC,
	[IsActive] ASC,
	[IsValidCertificate] ASC
)
INCLUDE([IncomeTaxNumber],[VATNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterTax_IsRegistered_IsActive_IsValidCertificate_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterTax_IsRegistered_IsActive_IsValidCertificate_] ON [dbo].[MasterTax]
(
	[IsRegistered] ASC,
	[IsActive] ASC,
	[IsValidCertificate] ASC
)
INCLUDE([IncomeTaxNumber],[VATNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterTax_IsRegistered_IsValidCertificate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterTax_IsRegistered_IsValidCertificate] ON [dbo].[MasterTax]
(
	[IsRegistered] ASC,
	[IsValidCertificate] ASC
)
INCLUDE([LastValidationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX2_MasterTax_IsRegistered_IsActive_IsValidCertificate_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX2_MasterTax_IsRegistered_IsActive_IsValidCertificate_] ON [dbo].[MasterTax]
(
	[IsRegistered] ASC,
	[IsActive] ASC,
	[IsValidCertificate] ASC
)
INCLUDE([IncomeTaxNumber],[VATNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterTax] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MasterTax] ADD  DEFAULT ((0)) FOR [IsVATVendor]
GO
ALTER TABLE [dbo].[MasterTax]  WITH CHECK ADD  CONSTRAINT [FK_MasterTax_MasterTaxStatus] FOREIGN KEY([IncomeTaxStatusID])
REFERENCES [dbo].[MasterTaxStatus] ([MasterTaxStatusID])
GO
ALTER TABLE [dbo].[MasterTax] CHECK CONSTRAINT [FK_MasterTax_MasterTaxStatus]
GO
ALTER TABLE [dbo].[MasterTax]  WITH CHECK ADD  CONSTRAINT [FK_MasterTax_MasterTaxStatus1] FOREIGN KEY([PAYEStatusID])
REFERENCES [dbo].[MasterTaxStatus] ([MasterTaxStatusID])
GO
ALTER TABLE [dbo].[MasterTax] CHECK CONSTRAINT [FK_MasterTax_MasterTaxStatus1]
GO
ALTER TABLE [dbo].[MasterTax]  WITH CHECK ADD  CONSTRAINT [FK_MasterTax_MasterTaxStatus2] FOREIGN KEY([VATStatusID])
REFERENCES [dbo].[MasterTaxStatus] ([MasterTaxStatusID])
GO
ALTER TABLE [dbo].[MasterTax] CHECK CONSTRAINT [FK_MasterTax_MasterTaxStatus2]
GO

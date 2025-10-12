USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterSupplierDetail]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterSupplierDetail](
	[MasterSupplierDetailID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierClassificationID] [int] NOT NULL,
	[SupplierSubClassificationID] [int] NOT NULL,
	[GovernmentTypeID] [int] NOT NULL,
	[IDTypeID] [int] NULL,
	[CountryOfOriginID] [int] NOT NULL,
	[BusinessStatusID] [int] NULL,
	[LegalName] [varchar](500) NULL,
	[TradingName] [varchar](50) NULL,
	[SAIDNumber] [varchar](50) NULL,
	[ForeignIDNumber] [varchar](50) NULL,
	[ForeignPassportNumber] [varchar](50) NULL,
	[WorkPermitNumber] [varchar](50) NULL,
	[SACompanyNumber] [varchar](50) NULL,
	[ForeignCompanyRegistrationNumber] [varchar](50) NULL,
	[InternationalSecuritiesIdentificationNumber] [varchar](50) NULL,
	[SATrustRegistrationNumber] [varchar](50) NULL,
	[ForeignTrustRegistrationNumber] [varchar](50) NULL,
	[AccountingOfficerInternalIdentificationNumber] [varchar](50) NULL,
	[RegistrationDate] [varchar](50) NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[IndustryClassificationID] [int] NULL,
	[CIPCSuppliedTradingName] [bit] NULL,
	[DateOperationsStarted] [datetime] NULL,
	[LastValidationDate] [datetime] NOT NULL,
	[NonProfitOrganisationNumber] [varchar](50) NULL,
	[IsListedOnStockExchange] [bit] NOT NULL,
	[IsOwnedByNaturalSAPerson] [bit] NOT NULL,
	[OoSIDNumber] [varchar](50) NULL,
	[FinancialYearStartDate] [datetime] NULL,
	[TotalAnnualTurnoverID] [int] NULL,
 CONSTRAINT [PK_MasterSupplierDetailID] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UNQ__MasterSupplierDetail__MasterSupplierIdentificationID] UNIQUE NONCLUSTERED 
(
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [_IX_MasterSupplierDetail_ForeignCompanyRegistrationNumber_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [_IX_MasterSupplierDetail_ForeignCompanyRegistrationNumber_] ON [dbo].[MasterSupplierDetail]
(
	[ForeignCompanyRegistrationNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER INDEX [_IX_MasterSupplierDetail_ForeignCompanyRegistrationNumber_] ON [dbo].[MasterSupplierDetail] DISABLE
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [_IX_MasterSupplierDetail_ForeignPassportNumber_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [_IX_MasterSupplierDetail_ForeignPassportNumber_] ON [dbo].[MasterSupplierDetail]
(
	[ForeignPassportNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER INDEX [_IX_MasterSupplierDetail_ForeignPassportNumber_] ON [dbo].[MasterSupplierDetail] DISABLE
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [INDEX_MasterSupplierDetail_Cover]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_MasterSupplierDetail_Cover] ON [dbo].[MasterSupplierDetail]
(
	[MasterSupplierIdentificationID] ASC,
	[MasterSupplierDetailID] ASC,
	[SupplierClassificationID] ASC,
	[SupplierSubClassificationID] ASC,
	[IDTypeID] ASC,
	[LegalName] ASC,
	[TradingName] ASC,
	[SAIDNumber] ASC,
	[ForeignIDNumber] ASC,
	[ForeignPassportNumber] ASC,
	[WorkPermitNumber] ASC,
	[SACompanyNumber] ASC,
	[ForeignCompanyRegistrationNumber] ASC
)
INCLUDE([TotalAnnualTurnoverID],[BusinessStatusID],[SATrustRegistrationNumber],[ForeignTrustRegistrationNumber],[InternationalSecuritiesIdentificationNumber],[AccountingOfficerInternalIdentificationNumber],[NonProfitOrganisationNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierDetail]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail] ON [dbo].[MasterSupplierDetail]
(
	[SupplierSubClassificationID] ASC,
	[MasterSupplierIdentificationID] ASC
)
INCLUDE([LegalName],[TradingName],[SAIDNumber],[ForeignIDNumber],[ForeignPassportNumber],[WorkPermitNumber],[SACompanyNumber],[ForeignCompanyRegistrationNumber],[InternationalSecuritiesIdentificationNumber],[SATrustRegistrationNumber],[ForeignTrustRegistrationNumber],[NonProfitOrganisationNumber],[OoSIDNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierDetail__SATrustRegistrationNumber_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail__SATrustRegistrationNumber_] ON [dbo].[MasterSupplierDetail]
(
	[SATrustRegistrationNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierDetail_GovernmentTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_GovernmentTypeID] ON [dbo].[MasterSupplierDetail]
(
	[GovernmentTypeID] ASC
)
INCLUDE([MasterSupplierIdentificationID],[LegalName],[OoSIDNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierDetail_GovernmentTypeID_MasterSupplierIdentificationID_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_GovernmentTypeID_MasterSupplierIdentificationID_] ON [dbo].[MasterSupplierDetail]
(
	[GovernmentTypeID] ASC
)
INCLUDE([MasterSupplierIdentificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierDetail_IDTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_IDTypeID] ON [dbo].[MasterSupplierDetail]
(
	[IDTypeID] ASC
)
INCLUDE([MasterSupplierIdentificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierDetail_LegalName]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_LegalName] ON [dbo].[MasterSupplierDetail]
(
	[LegalName] ASC
)
INCLUDE([MasterSupplierIdentificationID],[TradingName]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierDetail_Main]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_Main] ON [dbo].[MasterSupplierDetail]
(
	[MasterSupplierIdentificationID] ASC
)
INCLUDE([LegalName],[TradingName]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierDetail_NonProfitOrganisationNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_NonProfitOrganisationNumber] ON [dbo].[MasterSupplierDetail]
(
	[NonProfitOrganisationNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierDetail_SACompanyNumber_INCLU_MasterSupplierIdentificationID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_SACompanyNumber_INCLU_MasterSupplierIdentificationID] ON [dbo].[MasterSupplierDetail]
(
	[SACompanyNumber] ASC
)
INCLUDE([MasterSupplierIdentificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierDetail_SACompanyNumber_inclu_SAIDnumber_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_SACompanyNumber_inclu_SAIDnumber_] ON [dbo].[MasterSupplierDetail]
(
	[SACompanyNumber] ASC
)
INCLUDE([SAIDNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER INDEX [IX_MasterSupplierDetail_SACompanyNumber_inclu_SAIDnumber_] ON [dbo].[MasterSupplierDetail] DISABLE
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierDetail_SACompanyNumber_inclu_SAIDnumber_2]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_SACompanyNumber_inclu_SAIDnumber_2] ON [dbo].[MasterSupplierDetail]
(
	[SACompanyNumber] ASC
)
INCLUDE([SAIDNumber],[ForeignIDNumber],[ForeignPassportNumber],[WorkPermitNumber],[ForeignCompanyRegistrationNumber],[SATrustRegistrationNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER INDEX [IX_MasterSupplierDetail_SACompanyNumber_inclu_SAIDnumber_2] ON [dbo].[MasterSupplierDetail] DISABLE
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierDetail_SAIDNumber_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_SAIDNumber_] ON [dbo].[MasterSupplierDetail]
(
	[SAIDNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterSupplierDetail_SupplierClassificationID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_SupplierClassificationID] ON [dbo].[MasterSupplierDetail]
(
	[SupplierClassificationID] ASC
)
INCLUDE([MasterSupplierIdentificationID],[LastValidationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterSupplierDetail_TradingName]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterSupplierDetail_TradingName] ON [dbo].[MasterSupplierDetail]
(
	[TradingName] ASC
)
INCLUDE([MasterSupplierIdentificationID],[LegalName]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MSD_ForeignCompanyRegistrationNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MSD_ForeignCompanyRegistrationNumber] ON [dbo].[MasterSupplierDetail]
(
	[ForeignCompanyRegistrationNumber] ASC
)
WHERE ([ForeignCompanyRegistrationNumber] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF, DATA_COMPRESSION = PAGE) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MSD_ForeignPassportNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MSD_ForeignPassportNumber] ON [dbo].[MasterSupplierDetail]
(
	[ForeignPassportNumber] ASC
)
WHERE ([ForeignPassportNumber] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF, DATA_COMPRESSION = PAGE) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterSupplierDetail] ADD  DEFAULT ('1900/01/01') FOR [LastValidationDate]
GO
ALTER TABLE [dbo].[MasterSupplierDetail] ADD  DEFAULT ((0)) FOR [IsListedOnStockExchange]
GO
ALTER TABLE [dbo].[MasterSupplierDetail] ADD  DEFAULT ((0)) FOR [IsOwnedByNaturalSAPerson]
GO
ALTER TABLE [dbo].[MasterSupplierDetail]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierDetail_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierIdentificationID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[MasterSupplierDetail] CHECK CONSTRAINT [FK_MasterSupplierDetail_MasterSupplierIdentification]
GO
ALTER TABLE [dbo].[MasterSupplierDetail]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierDetail_MDGovernmentType] FOREIGN KEY([GovernmentTypeID])
REFERENCES [dbo].[MDGovernmentType] ([GovernmentTypeID])
GO
ALTER TABLE [dbo].[MasterSupplierDetail] CHECK CONSTRAINT [FK_MasterSupplierDetail_MDGovernmentType]
GO
ALTER TABLE [dbo].[MasterSupplierDetail]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierDetail_MDIDType] FOREIGN KEY([IDTypeID])
REFERENCES [dbo].[MDIDType] ([IDTypeID])
GO
ALTER TABLE [dbo].[MasterSupplierDetail] CHECK CONSTRAINT [FK_MasterSupplierDetail_MDIDType]
GO
ALTER TABLE [dbo].[MasterSupplierDetail]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierDetail_MDSupplierClassification] FOREIGN KEY([SupplierClassificationID])
REFERENCES [dbo].[MDSupplierClassification] ([SupplierClassificationID])
GO
ALTER TABLE [dbo].[MasterSupplierDetail] CHECK CONSTRAINT [FK_MasterSupplierDetail_MDSupplierClassification]
GO
ALTER TABLE [dbo].[MasterSupplierDetail]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierDetail_MDSupplierSubClassification] FOREIGN KEY([SupplierSubClassificationID])
REFERENCES [dbo].[MDSupplierSubClassification] ([SupplierSubClassificationID])
GO
ALTER TABLE [dbo].[MasterSupplierDetail] CHECK CONSTRAINT [FK_MasterSupplierDetail_MDSupplierSubClassification]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemRequirementsIndicator]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemRequirementsIndicator](
	[SystemRequirementsIndicatorID] [int] NOT NULL,
	[SAIDNumber] [bit] NULL,
	[ForeignIDNumber] [bit] NULL,
	[ForeignPassportNumber] [bit] NULL,
	[SACompanyOrCCRegNumber] [bit] NULL,
	[ForeignCompanyRegNumber] [bit] NULL,
	[SATrustRegNumber] [bit] NULL,
	[ForeignTrustRegNumber] [bit] NULL,
	[InternalIdentificationNumber] [bit] NULL,
	[PAYE] [bit] NULL,
	[VATNumber] [bit] NULL,
	[IncomeTaxRefNumber] [bit] NULL,
	[CIPCSuffix] [varchar](50) NULL,
	[IsActive] [bit] NOT NULL,
	[InternationalSecuritiesIdentificationNumber] [bit] NULL,
	[LinkIndicatorID] [int] NULL,
	[WorkPermitNumber] [bit] NULL,
	[CountryID] [int] NULL,
	[IDTypeID] [int] NULL,
	[NonProfitOrganisationNumber] [bit] NULL,
	[IsListedOnStockExchange] [bit] NULL,
	[IsOwnedByNaturalSAPerson] [bit] NULL,
	[OoSIDNumber] [bit] NULL,
	[TaxPinNumber] [bit] NOT NULL,
 CONSTRAINT [PK_SystemRequirementsIndicator] PRIMARY KEY CLUSTERED 
(
	[SystemRequirementsIndicatorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [CentralSupplierMaster_Prod_SystemRequirementsIndicator]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [CentralSupplierMaster_Prod_SystemRequirementsIndicator] ON [dbo].[SystemRequirementsIndicator]
(
	[IsActive] ASC,
	[IDTypeID] ASC
)
INCLUDE([SAIDNumber],[ForeignIDNumber],[ForeignPassportNumber],[SACompanyOrCCRegNumber],[ForeignCompanyRegNumber],[SATrustRegNumber],[ForeignTrustRegNumber],[InternalIdentificationNumber],[InternationalSecuritiesIdentificationNumber],[LinkIndicatorID],[WorkPermitNumber],[NonProfitOrganisationNumber],[IsListedOnStockExchange],[IsOwnedByNaturalSAPerson],[OoSIDNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_SystemRequirementsIndicator_LinkIndicatorID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_SystemRequirementsIndicator_LinkIndicatorID] ON [dbo].[SystemRequirementsIndicator]
(
	[LinkIndicatorID] ASC
)
INCLUDE([SAIDNumber],[ForeignIDNumber],[ForeignPassportNumber],[SACompanyOrCCRegNumber],[ForeignCompanyRegNumber],[SATrustRegNumber],[ForeignTrustRegNumber],[InternalIdentificationNumber],[PAYE],[VATNumber],[IncomeTaxRefNumber],[CIPCSuffix],[IsActive],[InternationalSecuritiesIdentificationNumber],[WorkPermitNumber],[CountryID],[IDTypeID],[OoSIDNumber],[TaxPinNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator] ADD  DEFAULT ((0)) FOR [NonProfitOrganisationNumber]
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator] ADD  DEFAULT ((0)) FOR [IsListedOnStockExchange]
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator] ADD  DEFAULT ((0)) FOR [IsOwnedByNaturalSAPerson]
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator] ADD  DEFAULT ((0)) FOR [OoSIDNumber]
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator] ADD  DEFAULT ((0)) FOR [TaxPinNumber]
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator]  WITH CHECK ADD  CONSTRAINT [FK_SystemRequirementsIndicator_LinkIndicator] FOREIGN KEY([LinkIndicatorID])
REFERENCES [dbo].[LinkIndicator] ([LinkIndicatorID])
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator] CHECK CONSTRAINT [FK_SystemRequirementsIndicator_LinkIndicator]
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator]  WITH CHECK ADD  CONSTRAINT [FK_SystemRequirementsIndicator_MDCountry] FOREIGN KEY([CountryID])
REFERENCES [dbo].[MDCountry] ([CountryID])
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator] CHECK CONSTRAINT [FK_SystemRequirementsIndicator_MDCountry]
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator]  WITH CHECK ADD  CONSTRAINT [FK_SystemRequirementsIndicator_MDIDType] FOREIGN KEY([IDTypeID])
REFERENCES [dbo].[MDIDType] ([IDTypeID])
GO
ALTER TABLE [dbo].[SystemRequirementsIndicator] CHECK CONSTRAINT [FK_SystemRequirementsIndicator_MDIDType]
GO

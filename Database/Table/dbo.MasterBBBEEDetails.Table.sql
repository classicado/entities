USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBBBEEDetails]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBBBEEDetails](
	[MasterBBBEEDetailsID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[CertificateTypeID] [int] NULL,
	[SectorCharterID] [int] NULL,
	[BBBEEVerificationRegulatorID] [int] NULL,
	[CertificateNumber] [varchar](100) NOT NULL,
	[CertificateIssueDate] [datetime] NOT NULL,
	[CertificateIssueExpiryDate] [datetime] NOT NULL,
	[VerificationRegulatorName] [varchar](100) NOT NULL,
	[VerificationRegulatorFirmName] [varchar](100) NOT NULL,
	[VerificationRegulatorFirmPracticeNumber] [varchar](100) NOT NULL,
	[VerificationRegulatorStatus] [varchar](100) NOT NULL,
	[BBBEEStatusLevelOfContributorID] [int] NULL,
	[BlackOwnership] [numeric](18, 2) NOT NULL,
	[BlackWomanOwnership] [numeric](18, 2) NOT NULL,
	[IsAcceptUnderstandAffidavid] [bit] NOT NULL,
	[CertificateSignByName] [varchar](100) NOT NULL,
	[CertificateSignDate] [datetime] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[SubSectorCharterID] [int] NULL,
	[AccountingOfficer] [varchar](100) NULL,
	[SAICANumber] [varchar](100) NULL,
	[SAIPANumber] [varchar](100) NULL,
	[ValueAddingSupplier] [bit] NULL,
	[AccessFinancialServicesScore] [numeric](18, 2) NULL,
	[EconomicDevelopmentScore] [numeric](18, 2) NULL,
	[EmploymentEquityScore] [numeric](18, 2) NULL,
	[EmpoweringSupplier] [bit] NULL,
	[EmpowermentFinancingScore] [numeric](18, 2) NULL,
	[EnterpriseDevelopmentScore] [numeric](18, 2) NULL,
	[EnterpriseSupplierDevelopmentScore] [numeric](18, 2) NULL,
	[FinancialYearEndDate] [datetime] NULL,
	[FinancialYearStartDate] [datetime] NULL,
	[ForeignOwnershipScore] [numeric](18, 2) NULL,
	[IRBARegisteredAuditorID] [int] NULL,
	[LandOwnershipScore] [numeric](18, 2) NULL,
	[ManagementControlScore] [numeric](18, 2) NULL,
	[OwnershipScore] [numeric](18, 2) NULL,
	[PreferentialProcurementScore] [numeric](18, 2) NULL,
	[SANASAccreditedAgencyID] [int] NULL,
	[SkillsDevelopmentScore] [numeric](18, 2) NULL,
	[SocioEconomicDevelopmentScore] [numeric](18, 2) NULL,
	[TotalAnnualTurnoverID] [int] NULL,
	[HasMilitaryVeterans] [bit] NULL,
	[HasPeopleWithDisabilities] [bit] NULL,
	[HasYouth] [bit] NULL,
	[LastValidationDate] [datetime] NULL,
	[ValidationStatusID] [int] NULL,
	[BBBEEStatusID] [int] NULL,
	[BlackDisabled] [numeric](18, 2) NOT NULL,
	[BlackLivingInRuralAreas] [numeric](18, 2) NOT NULL,
	[BlackLivingInTownships] [numeric](18, 2) NOT NULL,
	[BlackMilitaryVeterans] [numeric](18, 2) NOT NULL,
	[BlackUnemployed] [numeric](18, 2) NOT NULL,
	[BlackYouth] [numeric](18, 2) NOT NULL,
	[IsVerified] [bit] NULL,
	[SwornAffidavitExpiryDate] [datetime] NULL,
 CONSTRAINT [PK_MasterBBBEEDetails] PRIMARY KEY CLUSTERED 
(
	[MasterBBBEEDetailsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_MasterBBBEEDetails_BBBEEStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_MasterBBBEEDetails_BBBEEStatusID] ON [dbo].[MasterBBBEEDetails]
(
	[BBBEEStatusID] ASC
)
INCLUDE([CertificateTypeID],[CertificateIssueDate],[CertificateIssueExpiryDate],[CertificateSignDate],[SwornAffidavitExpiryDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_MasterBBBEEDetails_CertificateTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_MasterBBBEEDetails_CertificateTypeID] ON [dbo].[MasterBBBEEDetails]
(
	[CertificateTypeID] ASC
)
INCLUDE([CertificateIssueDate],[CertificateIssueExpiryDate],[CertificateSignDate],[BBBEEStatusID],[SwornAffidavitExpiryDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_MasterBBBEEDetails_CertificateTypeID_BBBEEStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_MasterBBBEEDetails_CertificateTypeID_BBBEEStatusID] ON [dbo].[MasterBBBEEDetails]
(
	[CertificateTypeID] ASC,
	[BBBEEStatusID] ASC
)
INCLUDE([LastValidationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] ADD  DEFAULT ((0.00)) FOR [BlackDisabled]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] ADD  DEFAULT ((0.00)) FOR [BlackLivingInRuralAreas]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] ADD  DEFAULT ((0.00)) FOR [BlackLivingInTownships]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] ADD  DEFAULT ((0.00)) FOR [BlackMilitaryVeterans]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] ADD  DEFAULT ((0.00)) FOR [BlackUnemployed]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] ADD  DEFAULT ((0.00)) FOR [BlackYouth]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEDetails_MDBBBEECertificateType] FOREIGN KEY([CertificateTypeID])
REFERENCES [dbo].[MDBBBEECertificateType] ([CertificateTypeID])
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] CHECK CONSTRAINT [FK_MasterBBBEEDetails_MDBBBEECertificateType]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEDetails_MDBBBEESectorCharter] FOREIGN KEY([SectorCharterID])
REFERENCES [dbo].[MDBBBEESectorCharter] ([SectorCharterID])
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] CHECK CONSTRAINT [FK_MasterBBBEEDetails_MDBBBEESectorCharter]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEDetails_MDBBBEEStatusLevelOfContributor] FOREIGN KEY([BBBEEStatusLevelOfContributorID])
REFERENCES [dbo].[MDBBBEEStatusLevelOfContributor] ([BBBEEStatusLevelOfContributorID])
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] CHECK CONSTRAINT [FK_MasterBBBEEDetails_MDBBBEEStatusLevelOfContributor]
GO
ALTER TABLE [dbo].[MasterBBBEEDetails]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEDetails_MDBBBEEVerificationRegulator] FOREIGN KEY([BBBEEVerificationRegulatorID])
REFERENCES [dbo].[MDBBBEEVerificationRegulator] ([BBBEEVerificationRegulatorID])
GO
ALTER TABLE [dbo].[MasterBBBEEDetails] CHECK CONSTRAINT [FK_MasterBBBEEDetails_MDBBBEEVerificationRegulator]
GO

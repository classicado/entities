USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBBBEE]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBBBEE](
	[MasterBBBEEID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[BBBEEStatusLevelOfContributorID] [int] NULL,
	[IsNotAvailable] [bit] NULL,
	[IsNonCompliantContributorAcknowledgement] [bit] NULL,
	[IsAreExemptedMicroEnterprise] [bit] NULL,
	[RevenueEqualLessEMEThreshold] [bit] NULL,
	[ValueAddingEnterprise] [bit] NOT NULL,
	[BBBEEVerificationRegulatorID] [int] NULL,
	[SANASBBBEEVerificationAgencyID] [int] NULL,
	[EMESectorCharter] [varchar](50) NULL,
	[SANASBBBEEVerificationAgencyNumber] [varchar](50) NULL,
	[SANASBBBEEVerificationAgencyStatus] [varchar](50) NULL,
	[IRBARegisteredAuditorName] [varchar](500) NULL,
	[IRBANumber] [varchar](50) NULL,
	[IRBARegisteredAuditFrim] [varchar](50) NULL,
	[IRBAPracticeNumber] [varchar](50) NULL,
	[RegisteredAuditorName] [varchar](500) NULL,
	[RegisteredAuditFrim] [varchar](50) NULL,
	[RegisteredPracticeNumber] [varchar](50) NULL,
	[AccountingOfficerName] [varchar](500) NULL,
	[AccountingOfficerNumber] [varchar](50) NULL,
	[AccountingOfficerPracticeNumber] [varchar](50) NULL,
	[BBBEECertificateNumber] [varchar](50) NULL,
	[BBBEECertificateIssueDate] [datetime] NULL,
	[BBBEECertificateExpireDate] [datetime] NULL,
	[PercentageBlackOwnership] [decimal](18, 2) NULL,
	[PercentageWomanOwnership] [decimal](18, 2) NULL,
	[TotalScore] [decimal](18, 2) NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MasterBBBEE] PRIMARY KEY CLUSTERED 
(
	[MasterBBBEEID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBBBEE] ADD  DEFAULT ((1)) FOR [IsActive]
GO

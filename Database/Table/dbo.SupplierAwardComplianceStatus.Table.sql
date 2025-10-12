USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierAwardComplianceStatus]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierAwardComplianceStatus](
	[SupplierAwardComplianceStatusId] [int] IDENTITY(1,1) NOT NULL,
	[IsTaxStatusValid] [bit] NULL,
	[IsGovEmp] [bit] NULL,
	[IsSupplierRestricted] [bit] NULL,
	[TaxVerificationRespond] [varchar](500) NULL,
	[SupplierNumber] [varchar](50) NULL,
	[TaxLastValidationDate] [datetime] NULL,
	[IsActive] [bit] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditedUserID] [int] NULL,
	[EditedDate] [datetime] NULL,
	[MasterBBBEEDetailsID] [int] NULL,
	[BBBEEStatusID] [int] NULL,
	[PossibleCollusionCount] [int] NULL,
	[GovEmpLastValidationDate] [datetime] NULL,
	[RestrictedSupplierLastValidationDate] [datetime] NULL,
	[BBBEELevelOfContribution] [int] NULL,
	[BBBEELastValidationDate] [datetime] NULL,
	[RFQID] [int] NULL,
	[RestrictedDirectorLastValidationDate] [datetime] NULL,
	[IsDirectorRestricted] [bit] NULL,
 CONSTRAINT [PK_SupplierAwardComplianceStatus] PRIMARY KEY CLUSTERED 
(
	[SupplierAwardComplianceStatusId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

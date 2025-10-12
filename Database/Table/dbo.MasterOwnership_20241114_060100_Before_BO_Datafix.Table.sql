USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterOwnership_20241114_060100_Before_BO_Datafix]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterOwnership_20241114_060100_Before_BO_Datafix](
	[MasterOwnershipID] [int] IDENTITY(1,1) NOT NULL,
	[IsRegistered] [bit] NULL,
	[CountryID] [int] NULL,
	[IDTypeID] [int] NULL,
	[DirectorStatusID] [int] NULL,
	[IDNumber] [varchar](50) NULL,
	[SAIDNumber] [varchar](50) NULL,
	[ForeignIDNUmber] [varchar](50) NULL,
	[ForeignPassportNumber] [varchar](50) NULL,
	[WorkPermitNumber] [varchar](50) NULL,
	[Name] [varchar](500) NULL,
	[Surname] [varchar](500) NULL,
	[AppointmentDate] [datetime] NULL,
	[IsActive] [bit] NOT NULL,
	[CeatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[DirectorTypeID] [int] NULL,
	[LastValidationDate] [datetime] NOT NULL,
	[CellphoneNumber] [varchar](50) NULL,
	[Email] [varchar](50) NULL,
	[EthnicGroupID] [int] NULL,
	[GenderID] [int] NULL,
	[IsOwner] [bit] NOT NULL,
	[IsSIImport] [bit] NOT NULL,
	[OwnershipPercentage] [numeric](18, 2) NULL,
	[SuburbID] [int] NULL,
	[SACompanyRegistrationNumber] [varchar](50) NULL,
	[CIPCOriginalNumber] [varchar](50) NULL,
	[SATrustNumber] [varchar](50) NULL,
	[NonProfitOrganisationNumber] [varchar](50) NULL,
	[OwnershipSource] [varchar](255) NULL,
	[OwnershipLastValidationDate] [datetime] NULL
) ON [PRIMARY]
GO

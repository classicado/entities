USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierMasterRecordsRequireReverificationForSupplierOoSIDNoAgainstMD]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierMasterRecordsRequireReverificationForSupplierOoSIDNoAgainstMD](
	[SupplierNumber] [varchar](50) NOT NULL,
	[SecurityNumber] [uniqueidentifier] NOT NULL,
	[LastValidationDate] [datetime] NULL,
	[VerifyCIPCDir] [bit] NULL,
	[VerifyTax] [bit] NULL,
	[VerifyRestrictedSupp] [bit] NULL,
	[VerifyGovEmployee] [bit] NULL,
	[VerifyCIPCEnt] [bit] NULL,
	[VerifyOoS] [bit] NULL,
	[VerifyAccreditations] [bit] NULL,
	[VerifyDHA] [bit] NULL,
	[VerifyCIPCBBBEEDetails] [bit] NULL
) ON [PRIMARY]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierRestrictionLog]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierRestrictionLog](
	[GMCRefNumber] [varchar](100) NULL,
	[PeriodFrom] [datetime] NULL,
	[PeriodTo] [datetime] NULL,
	[MDSupplierRestrictionStatusID] [int] NULL,
	[MDGovermentTypeID] [int] NULL,
	[CompanyIDNumber] [varchar](100) NULL,
	[LegalName] [varchar](500) NULL,
	[TradingName] [varchar](500) NULL,
	[SupplierType] [varchar](100) NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[IsActive] [bit] NULL,
	[Deleted] [bit] NULL,
	[SupplierNumber] [varchar](20) NULL,
	[MDSupplierRestrictionTypeID] [int] NOT NULL,
	[IdentificationNumber] [varchar](50) NOT NULL,
	[MDSupplierRestrictionRejectionReasonID] [int] NULL,
	[IDTypeId] [int] NULL,
	[SupplierSubType] [varchar](500) NULL,
	[AuthorisedBy] [varchar](500) NULL,
	[AuthorisedDate] [datetime] NULL,
	[LogCreatedDate] [datetime] NULL,
	[SupplierRestrictionID] [int] NULL,
	[LogID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[DateInstruction] [datetime] NULL,
 CONSTRAINT [PK_LogID] PRIMARY KEY CLUSTERED 
(
	[LogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

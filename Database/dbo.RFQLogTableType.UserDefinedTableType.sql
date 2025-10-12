USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[RFQLogTableType]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[RFQLogTableType] AS TABLE(
	[RFQID] [int] NOT NULL,
	[OOSPublisherID] [int] NOT NULL,
	[OOsRFQCode] [varchar](500) NULL,
	[CSDRFQCode] [uniqueidentifier] NOT NULL,
	[Title] [varchar](225) NULL,
	[RFQDistributorUserID] [int] NOT NULL,
	[GeneralInformation] [varchar](500) NULL,
	[StartDate] [datetime] NULL,
	[ClosingDate] [datetime] NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[EnquiryEmail] [varchar](255) NULL,
	[MDRFQStatusID] [int] NULL,
	[MDRFQCancellationReasonID] [int] NULL,
	[InvitedSupplierCount] [int] NULL,
	[RFQFilesCount] [int] NULL,
	[ValidityDate] [datetime] NULL,
	[MDRFQAuthoriserStatusID] [int] NULL,
	[AuthorisedBy] [int] NULL,
	[AuthorisedDate] [datetime] NULL
)
GO

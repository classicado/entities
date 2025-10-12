USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[RFQCriteriaAttachmentsType]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[RFQCriteriaAttachmentsType] AS TABLE(
	[AttachmentID] [int] NULL,
	[RFQID] [int] NULL,
	[CriteriaID] [int] NULL,
	[TempID] [uniqueidentifier] NOT NULL,
	[Heading] [varchar](250) NULL,
	[Content] [varchar](max) NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditedUserID] [int] NULL,
	[EditedDate] [datetime] NULL,
	[Deleted] [bit] NULL
)
GO

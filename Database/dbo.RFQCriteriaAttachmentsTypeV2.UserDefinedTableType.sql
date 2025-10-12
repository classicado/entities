USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[RFQCriteriaAttachmentsTypeV2]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[RFQCriteriaAttachmentsTypeV2] AS TABLE(
	[AttachmentID] [int] NULL,
	[CriteriaID] [int] NULL,
	[RFQID] [int] NULL,
	[Heading] [nvarchar](255) NULL,
	[Content] [nvarchar](max) NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditedUserID] [int] NULL,
	[EditedDate] [datetime] NULL,
	[Deleted] [bit] NULL,
	[TempID] [uniqueidentifier] NULL
)
GO

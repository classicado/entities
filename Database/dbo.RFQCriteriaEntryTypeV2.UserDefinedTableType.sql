USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[RFQCriteriaEntryTypeV2]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[RFQCriteriaEntryTypeV2] AS TABLE(
	[CriteriaEntryID] [int] NULL,
	[CriteriaID] [int] NULL,
	[RFQID] [int] NULL,
	[Description] [nvarchar](255) NULL,
	[Value] [int] NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditedUserID] [int] NULL,
	[EditedDate] [datetime] NULL,
	[Deleted] [bit] NULL,
	[TempID] [uniqueidentifier] NULL
)
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[RFQCriteriaEntryType]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[RFQCriteriaEntryType] AS TABLE(
	[CriteriaEntryID] [int] NULL,
	[RFQID] [int] NULL,
	[CriteriaID] [int] NULL,
	[TempID] [uniqueidentifier] NOT NULL,
	[Description] [varchar](500) NULL,
	[Value] [int] NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL DEFAULT (getdate()),
	[EditedUserID] [int] NULL,
	[EditedDate] [datetime] NULL,
	[Deleted] [bit] NOT NULL DEFAULT ((0))
)
GO

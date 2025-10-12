USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[RFQCriteriaType]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[RFQCriteriaType] AS TABLE(
	[CriteriaID] [int] NULL,
	[TempID] [uniqueidentifier] NOT NULL,
	[CriteriaDescription] [varchar](500) NULL,
	[Weight] [int] NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL DEFAULT (getdate()),
	[EditedUserID] [int] NULL,
	[EditedDate] [datetime] NULL,
	[Deleted] [bit] NOT NULL DEFAULT ((0))
)
GO

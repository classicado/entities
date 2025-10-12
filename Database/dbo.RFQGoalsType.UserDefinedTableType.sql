USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[RFQGoalsType]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[RFQGoalsType] AS TABLE(
	[GoalID] [int] NULL,
	[Description] [varchar](250) NULL,
	[Points] [int] NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditedUserID] [int] NULL,
	[EditedDate] [datetime] NULL,
	[Deleted] [bit] NULL
)
GO

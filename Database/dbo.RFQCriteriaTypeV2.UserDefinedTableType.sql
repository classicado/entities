USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[RFQCriteriaTypeV2]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[RFQCriteriaTypeV2] AS TABLE(
	[CriteriaID] [int] NULL,
	[RFQID] [int] NULL,
	[CriteriaDescription] [nvarchar](500) NULL,
	[Weight] [decimal](5, 2) NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditedUserID] [int] NULL,
	[EditedDate] [datetime] NULL,
	[FunctionalityEvaluationRequired] [bit] NULL,
	[MinimumThresholdScore] [int] NULL,
	[MaximumScore] [int] NULL,
	[Deleted] [bit] NULL,
	[TempID] [uniqueidentifier] NULL
)
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[WorkflowGroup]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[WorkflowGroup](
	[WorkflowGroupId] [int] IDENTITY(1,1) NOT NULL,
	[GroupName] [varchar](500) NOT NULL,
	[RolesIds] [varchar](50) NOT NULL,
	[EditDate] [datetime] NULL,
	[CreateDate] [datetime] NOT NULL,
	[EditUserId] [int] NULL,
	[CreateUserId] [int] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[OrganOfStateId] [int] NULL,
	[Rolesource] [varchar](50) NULL,
	[CreatedUserOrganOfStateId] [int] NULL,
 CONSTRAINT [PK_WorkflowGroup] PRIMARY KEY CLUSTERED 
(
	[WorkflowGroupId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

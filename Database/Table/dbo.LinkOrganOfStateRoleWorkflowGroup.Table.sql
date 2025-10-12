USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkOrganOfStateRoleWorkflowGroup]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkOrganOfStateRoleWorkflowGroup](
	[LinkOrganOfStateRoleWorkflowGroupId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NULL,
	[RoleId] [int] NULL,
	[WorkflowGroupId] [int] NULL,
	[OrganOfStateId] [int] NULL,
 CONSTRAINT [PK_LinkOrganOfStateRoleWorflowGroup] PRIMARY KEY CLUSTERED 
(
	[LinkOrganOfStateRoleWorkflowGroupId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkOrganOfStateRoleWorkflowGroup]  WITH CHECK ADD  CONSTRAINT [FK_LinkOrganOfStateRoleWorkflowGroup_WorkflowGroup] FOREIGN KEY([WorkflowGroupId])
REFERENCES [dbo].[WorkflowGroup] ([WorkflowGroupId])
GO
ALTER TABLE [dbo].[LinkOrganOfStateRoleWorkflowGroup] CHECK CONSTRAINT [FK_LinkOrganOfStateRoleWorkflowGroup_WorkflowGroup]
GO

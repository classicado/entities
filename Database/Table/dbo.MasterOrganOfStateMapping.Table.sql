USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterOrganOfStateMapping]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterOrganOfStateMapping](
	[MasterOrganOfStateMappingID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[GovernmentTypeID] [int] NOT NULL,
	[DepartmentFromDPSA] [varchar](250) NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[IsActive] [bit] NOT NULL,
 CONSTRAINT [PK_MasterOrganOfStateMapping] PRIMARY KEY CLUSTERED 
(
	[MasterOrganOfStateMappingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterOrganOfStateMapping] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[MasterOrganOfStateMapping] ADD  DEFAULT (getdate()) FOR [EditDate]
GO

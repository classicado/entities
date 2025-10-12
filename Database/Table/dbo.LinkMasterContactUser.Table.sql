USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterContactUser]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterContactUser](
	[MasterContactID] [int] NOT NULL,
	[UserID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterContactUser] PRIMARY KEY CLUSTERED 
(
	[MasterContactID] ASC,
	[UserID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [NCI_LinkMasterContactUser_UserID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCI_LinkMasterContactUser_UserID] ON [dbo].[LinkMasterContactUser]
(
	[UserID] ASC
)
INCLUDE([MasterContactID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterContactUser]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterContactUser_MasterContact] FOREIGN KEY([MasterContactID])
REFERENCES [dbo].[MasterContact] ([MasterContactID])
GO
ALTER TABLE [dbo].[LinkMasterContactUser] CHECK CONSTRAINT [FK_LinkMasterContactUser_MasterContact]
GO

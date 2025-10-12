USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierUser]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierUser](
	[UserID] [int] NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[RoleID] [int] NULL,
	[IsActive] [bit] NULL,
 CONSTRAINT [PK_LinkMasterSupplierUser] PRIMARY KEY CLUSTERED 
(
	[UserID] ASC,
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INX_LinkMasterSupplierUser_MasterSupplierIdentificationID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_LinkMasterSupplierUser_MasterSupplierIdentificationID] ON [dbo].[LinkMasterSupplierUser]
(
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [INX_LinkMasterSupplierUser_UserID_IsActive]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_LinkMasterSupplierUser_UserID_IsActive] ON [dbo].[LinkMasterSupplierUser]
(
	[UserID] ASC,
	[IsActive] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [NCI_LinkMasterSupplierUser_UserID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCI_LinkMasterSupplierUser_UserID] ON [dbo].[LinkMasterSupplierUser]
(
	[UserID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierUser] ADD  CONSTRAINT [DF_LinkMasterSupplierUser_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[LinkMasterSupplierUser]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierUser_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierIdentificationID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierUser] CHECK CONSTRAINT [FK_LinkMasterSupplierUser_MasterSupplierIdentification]
GO

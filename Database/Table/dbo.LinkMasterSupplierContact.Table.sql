USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierContact]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierContact](
	[MasterContactID] [int] NOT NULL,
	[MasterSupplierID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierContact] PRIMARY KEY CLUSTERED 
(
	[MasterContactID] ASC,
	[MasterSupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_LinkMasterSupplierContact_MasterSupplierID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_LinkMasterSupplierContact_MasterSupplierID] ON [dbo].[LinkMasterSupplierContact]
(
	[MasterSupplierID] ASC
)
INCLUDE([MasterContactID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierContact]  WITH NOCHECK ADD  CONSTRAINT [FK_LinkMasterSupplierContact_MasterContact] FOREIGN KEY([MasterContactID])
REFERENCES [dbo].[MasterContact] ([MasterContactID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierContact] NOCHECK CONSTRAINT [FK_LinkMasterSupplierContact_MasterContact]
GO
ALTER TABLE [dbo].[LinkMasterSupplierContact]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierContact_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierContact] CHECK CONSTRAINT [FK_LinkMasterSupplierContact_MasterSupplierIdentification]
GO

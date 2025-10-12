USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierOwnership]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierOwnership](
	[MasterOwnershipID] [int] NOT NULL,
	[MasterSupplierID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierOwnership] PRIMARY KEY CLUSTERED 
(
	[MasterOwnershipID] ASC,
	[MasterSupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_LinkMasterSupplierOwnership_MasterSupplierID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_LinkMasterSupplierOwnership_MasterSupplierID] ON [dbo].[LinkMasterSupplierOwnership]
(
	[MasterSupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_LinkMasterSupplierOwnership_Both]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_LinkMasterSupplierOwnership_Both] ON [dbo].[LinkMasterSupplierOwnership]
(
	[MasterOwnershipID] ASC
)
INCLUDE([MasterSupplierID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_LinkMasterSupplierOwnership_Supplier]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_LinkMasterSupplierOwnership_Supplier] ON [dbo].[LinkMasterSupplierOwnership]
(
	[MasterSupplierID] ASC
)
INCLUDE([MasterOwnershipID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_lmso_MasterOwnershipID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_lmso_MasterOwnershipID] ON [dbo].[LinkMasterSupplierOwnership]
(
	[MasterOwnershipID] ASC
)
INCLUDE([MasterSupplierID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_lmso_MasterSupplierID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_lmso_MasterSupplierID] ON [dbo].[LinkMasterSupplierOwnership]
(
	[MasterSupplierID] ASC
)
INCLUDE([MasterOwnershipID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierOwnership]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierOwnership_MasterOwnership] FOREIGN KEY([MasterOwnershipID])
REFERENCES [dbo].[MasterOwnership] ([MasterOwnershipID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierOwnership] CHECK CONSTRAINT [FK_LinkMasterSupplierOwnership_MasterOwnership]
GO
ALTER TABLE [dbo].[LinkMasterSupplierOwnership]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierOwnership_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierOwnership] CHECK CONSTRAINT [FK_LinkMasterSupplierOwnership_MasterSupplierIdentification]
GO

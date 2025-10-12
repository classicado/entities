USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierAddress]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierAddress](
	[MasterSupplierID] [int] NOT NULL,
	[MasterAddressID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierAddress] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierID] ASC,
	[MasterAddressID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_LinkMasterSupplierAddress_MasterAddressID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_LinkMasterSupplierAddress_MasterAddressID] ON [dbo].[LinkMasterSupplierAddress]
(
	[MasterAddressID] ASC
)
INCLUDE([MasterSupplierID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_LinkMasterSupplierAddress_Both]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_LinkMasterSupplierAddress_Both] ON [dbo].[LinkMasterSupplierAddress]
(
	[MasterAddressID] ASC
)
INCLUDE([MasterSupplierID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_LinkMasterSupplierAddress_MasterSupplierID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_LinkMasterSupplierAddress_MasterSupplierID] ON [dbo].[LinkMasterSupplierAddress]
(
	[MasterSupplierID] ASC,
	[MasterAddressID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_LinkMasterSupplierAddress_Supplier]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_LinkMasterSupplierAddress_Supplier] ON [dbo].[LinkMasterSupplierAddress]
(
	[MasterSupplierID] ASC
)
INCLUDE([MasterAddressID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_LMSA_MasterSupplierID_IncAddress]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_LMSA_MasterSupplierID_IncAddress] ON [dbo].[LinkMasterSupplierAddress]
(
	[MasterSupplierID] ASC
)
INCLUDE([MasterAddressID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierAddress]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierAddress_MasterAddress] FOREIGN KEY([MasterAddressID])
REFERENCES [dbo].[MasterAddress] ([MasterAddressID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierAddress] CHECK CONSTRAINT [FK_LinkMasterSupplierAddress_MasterAddress]
GO
ALTER TABLE [dbo].[LinkMasterSupplierAddress]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierAddress_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierAddress] CHECK CONSTRAINT [FK_LinkMasterSupplierAddress_MasterSupplierIdentification]
GO

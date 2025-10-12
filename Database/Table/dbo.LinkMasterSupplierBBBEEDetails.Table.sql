USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierBBBEEDetails]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierBBBEEDetails](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[MasterBBBEEDetailsID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierBBBEEDetails] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC,
	[MasterBBBEEDetailsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_LinkMasterSupplierBBBEEDetails_MasterBBBEEDetailsID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_LinkMasterSupplierBBBEEDetails_MasterBBBEEDetailsID] ON [dbo].[LinkMasterSupplierBBBEEDetails]
(
	[MasterBBBEEDetailsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierBBBEEDetails]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierBBBEEDetails_MasterBBBEEDetails] FOREIGN KEY([MasterBBBEEDetailsID])
REFERENCES [dbo].[MasterBBBEEDetails] ([MasterBBBEEDetailsID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierBBBEEDetails] CHECK CONSTRAINT [FK_LinkMasterSupplierBBBEEDetails_MasterBBBEEDetails]
GO
ALTER TABLE [dbo].[LinkMasterSupplierBBBEEDetails]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierBBBEEDetails_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierIdentificationID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierBBBEEDetails] CHECK CONSTRAINT [FK_LinkMasterSupplierBBBEEDetails_MasterSupplierIdentification]
GO

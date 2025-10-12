USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierTax]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierTax](
	[MasterTaxID] [int] NOT NULL,
	[MasterSupplierID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierTax] PRIMARY KEY CLUSTERED 
(
	[MasterTaxID] ASC,
	[MasterSupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INX_LinkMasterSupplierTax_MasterSupplierID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [INX_LinkMasterSupplierTax_MasterSupplierID] ON [dbo].[LinkMasterSupplierTax]
(
	[MasterSupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [NCI_LinkMasterSupplierTax_MasterTaxID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [NCI_LinkMasterSupplierTax_MasterTaxID] ON [dbo].[LinkMasterSupplierTax]
(
	[MasterTaxID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierTax]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierTax_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierTax] CHECK CONSTRAINT [FK_LinkMasterSupplierTax_MasterSupplierIdentification]
GO
ALTER TABLE [dbo].[LinkMasterSupplierTax]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierTax_MasterTax] FOREIGN KEY([MasterTaxID])
REFERENCES [dbo].[MasterTax] ([MasterTaxID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierTax] CHECK CONSTRAINT [FK_LinkMasterSupplierTax_MasterTax]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierIdentification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierIdentification](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[MasterSupplierDetailID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplier] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC,
	[MasterSupplierDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierIdentification]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierIdentification_MasterSupplierDetail] FOREIGN KEY([MasterSupplierDetailID])
REFERENCES [dbo].[MasterSupplierDetail] ([MasterSupplierDetailID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierIdentification] CHECK CONSTRAINT [FK_LinkMasterSupplierIdentification_MasterSupplierDetail]
GO
ALTER TABLE [dbo].[LinkMasterSupplierIdentification]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierIdentification_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierIdentificationID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierIdentification] CHECK CONSTRAINT [FK_LinkMasterSupplierIdentification_MasterSupplierIdentification]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterAddress]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterAddress](
	[MasterDetailID] [int] NOT NULL,
	[MasterAddressID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterAddress] PRIMARY KEY CLUSTERED 
(
	[MasterDetailID] ASC,
	[MasterAddressID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterAddress]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterAddress_MasterSupplierIdentification] FOREIGN KEY([MasterDetailID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterAddress] CHECK CONSTRAINT [FK_LinkMasterAddress_MasterSupplierIdentification]
GO

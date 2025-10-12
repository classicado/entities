USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterOwnership]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterOwnership](
	[MasterDetailID] [int] NOT NULL,
	[MasterOwnershipID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterOwnership] PRIMARY KEY CLUSTERED 
(
	[MasterDetailID] ASC,
	[MasterOwnershipID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterOwnership]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterOwnership_MasterSupplierIdentification] FOREIGN KEY([MasterDetailID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterOwnership] CHECK CONSTRAINT [FK_LinkMasterOwnership_MasterSupplierIdentification]
GO

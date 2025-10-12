USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierBankAccount]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierBankAccount](
	[MasterSupplierID] [int] NOT NULL,
	[MasterBankAccountID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierBankAccount_1] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierID] ASC,
	[MasterBankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierBankAccount]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierBankAccount_MasterBankAccount] FOREIGN KEY([MasterBankAccountID])
REFERENCES [dbo].[MasterBankAccount] ([MasterBankAccountID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierBankAccount] CHECK CONSTRAINT [FK_LinkMasterSupplierBankAccount_MasterBankAccount]
GO
ALTER TABLE [dbo].[LinkMasterSupplierBankAccount]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierBankAccount_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierBankAccount] CHECK CONSTRAINT [FK_LinkMasterSupplierBankAccount_MasterSupplierIdentification]
GO

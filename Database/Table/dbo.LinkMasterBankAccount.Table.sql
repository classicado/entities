USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterBankAccount]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterBankAccount](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[MasterBankAccountID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterBankAccount] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC,
	[MasterBankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_LinkMasterBankAccount_MasterBankAccountID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_LinkMasterBankAccount_MasterBankAccountID] ON [dbo].[LinkMasterBankAccount]
(
	[MasterBankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [INDEX_LinkMasterBankAccount_MasterBankAccountID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [INDEX_LinkMasterBankAccount_MasterBankAccountID] ON [dbo].[LinkMasterBankAccount]
(
	[MasterBankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterBankAccount]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterBankAccount_MasterBankAccount] FOREIGN KEY([MasterBankAccountID])
REFERENCES [dbo].[MasterBankAccount] ([MasterBankAccountID])
GO
ALTER TABLE [dbo].[LinkMasterBankAccount] CHECK CONSTRAINT [FK_LinkMasterBankAccount_MasterBankAccount]
GO
ALTER TABLE [dbo].[LinkMasterBankAccount]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterBankAccount_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierIdentificationID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[LinkMasterBankAccount] CHECK CONSTRAINT [FK_LinkMasterBankAccount_MasterSupplierIdentification]
GO

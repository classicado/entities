USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterBankAccountContacts]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterBankAccountContacts](
	[MasterBankAccountID] [int] NOT NULL,
	[MasterContactID] [int] NOT NULL,
	[ReceiveFundingPartnerOTP] [bit] NOT NULL,
 CONSTRAINT [PK_LinkMasterBankAccountContacts_1] PRIMARY KEY CLUSTERED 
(
	[MasterBankAccountID] ASC,
	[MasterContactID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_LinkMasterBankAccountContacts_MasterContactID_ReceiveFundingPartnerOTP]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_LinkMasterBankAccountContacts_MasterContactID_ReceiveFundingPartnerOTP] ON [dbo].[LinkMasterBankAccountContacts]
(
	[MasterContactID] ASC,
	[ReceiveFundingPartnerOTP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterBankAccountContacts] ADD  DEFAULT ((0)) FOR [ReceiveFundingPartnerOTP]
GO
ALTER TABLE [dbo].[LinkMasterBankAccountContacts]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterBankAccountContacts_MasterBankAccount] FOREIGN KEY([MasterBankAccountID])
REFERENCES [dbo].[MasterBankAccount] ([MasterBankAccountID])
GO
ALTER TABLE [dbo].[LinkMasterBankAccountContacts] CHECK CONSTRAINT [FK_LinkMasterBankAccountContacts_MasterBankAccount]
GO
ALTER TABLE [dbo].[LinkMasterBankAccountContacts]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterBankAccountContacts_MasterContact] FOREIGN KEY([MasterContactID])
REFERENCES [dbo].[MasterContact] ([MasterContactID])
GO
ALTER TABLE [dbo].[LinkMasterBankAccountContacts] CHECK CONSTRAINT [FK_LinkMasterBankAccountContacts_MasterContact]
GO

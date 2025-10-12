USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBankAccountVerificationResponse]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBankAccountVerificationResponse](
	[MasterBankAccountVerificationResponseID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterBankAccountID] [int] NOT NULL,
	[BankVerificationResponseID] [int] NOT NULL,
	[ResponseDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MasterBankAccountVerificationResponse] PRIMARY KEY CLUSTERED 
(
	[MasterBankAccountVerificationResponseID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INDEX_MasterBankAccountVerificationResponse]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_MasterBankAccountVerificationResponse] ON [dbo].[MasterBankAccountVerificationResponse]
(
	[MasterBankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccountVerificationResponse_BankVerificationResponseID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccountVerificationResponse_BankVerificationResponseID] ON [dbo].[MasterBankAccountVerificationResponse]
(
	[BankVerificationResponseID] ASC
)
INCLUDE([MasterBankAccountID],[ResponseDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBankAccountVerificationResponse]  WITH CHECK ADD  CONSTRAINT [FK_MasterBankAccountVerificationResponse_MasterBankAccount] FOREIGN KEY([MasterBankAccountID])
REFERENCES [dbo].[MasterBankAccount] ([MasterBankAccountID])
GO
ALTER TABLE [dbo].[MasterBankAccountVerificationResponse] CHECK CONSTRAINT [FK_MasterBankAccountVerificationResponse_MasterBankAccount]
GO
ALTER TABLE [dbo].[MasterBankAccountVerificationResponse]  WITH CHECK ADD  CONSTRAINT [FK_MasterBankAccountVerificationResponse_MDBankVerificationResponse] FOREIGN KEY([BankVerificationResponseID])
REFERENCES [dbo].[MDBankVerificationResponse] ([BankVerificationResponseID])
GO
ALTER TABLE [dbo].[MasterBankAccountVerificationResponse] CHECK CONSTRAINT [FK_MasterBankAccountVerificationResponse_MDBankVerificationResponse]
GO

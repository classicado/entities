USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBankAccountPriorityVerification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBankAccountPriorityVerification](
	[MasterBankAccountPriorityVerificationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterBankAccountID] [int] NOT NULL,
 CONSTRAINT [PK_MasterBankAccountPriorityVerification] PRIMARY KEY CLUSTERED 
(
	[MasterBankAccountPriorityVerificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterBankAccountPriorityVerification_MasterBankAccountID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterBankAccountPriorityVerification_MasterBankAccountID] ON [dbo].[MasterBankAccountPriorityVerification]
(
	[MasterBankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

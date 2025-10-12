USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSNTables]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



CREATE VIEW [dbo].[vSNTables]
WITH SCHEMABINDING
AS

select b.LogID,b.BatchDate, b.BatchNumber, b.FileName, b.UploadDownload, b.IsComplete
	,s.SafetyNetLogBatchV2SupplierID,s.SupplierStatus, s.SupplierNumber, s.LastNameLegalName, s.Title, s.Initials,s.FirstName, s.IDNumber
	,ba.SafetyNetLogBatchV2BankAccountID, ba.BankAccountStatus , ba.BankAccountNumber, ba.MasterBankID, ba.ReasonCode, ba.Verified, ba.BranchName, ba.BankBranchNumber
	from dbo.SafetyNetLogBatch b
		inner join dbo.SafetyNetLogBatchV2Suppliers s on s.LogID=b.LogID
		inner join dbo.SafetyNetLogBatchV2BankAccounts ba on ba.SafetyNetLogBatchV2SupplierID=s.SafetyNetLogBatchV2SupplierID
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
/****** Object:  Index [idx_vSNTables_]    Script Date: 2025-10-12 12:09:40 PM ******/
CREATE UNIQUE CLUSTERED INDEX [idx_vSNTables_] ON [dbo].[vSNTables]
(
	[SafetyNetLogBatchV2BankAccountID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = ON, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = OFF, ALLOW_PAGE_LOCKS = OFF, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
/****** Object:  Index [ix_SupplierNumber_UploadDownload_Includes]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_SupplierNumber_UploadDownload_Includes] ON [dbo].[vSNTables]
(
	[SupplierNumber] ASC,
	[UploadDownload] ASC
)
INCLUDE([BatchDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = ON, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

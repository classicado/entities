USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vPMGLogTable]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vPMGLogTable]
AS
SELECT 
	l.LogID
	,l.BatchDate
	,l.BatchNumber
	,l.FileName
	,l.UploadDownload
	,l.IsComplete
	,l.InterfaceFileVersion
	,s.SafetyNetLogBatchV2SupplierID
	,s.SupplierNumber
	,s.IDNumber
	,s.LastNameLegalName collate Latin1_General_CS_AS LastNameLegalName
	,s.Title
	,s.Initials
	,s.FirstName
	,s.SupplierStatus
	,s.OoSNumber
	,s.OoSType
	,b.SafetyNetLogBatchV2BankAccountID
	,b.MasterBankID
	,b.BranchName
	,b.BankBranchNumber
	,STUFF(b.BankAccountNumber, 1, 5, 'xxxxx') BankAccountNumber
	,b.BankAccountStatus
	,b.Verified
	,b.Processed
	,b.ReasonCode
	,mdr.Name [Reason]
	,BR.Status1 MasterStatus1
	,BR.Status1ID MasterStatus1ID
	,BR.MasterStatus2-- MasterStatus2
	,BR.MasterStatus2ID
	,BR.EditDate [MasterEditDate]
	--,BR.RespDate MasterDate
	--,BR.RespCode MasterCode
	,BR.MasterBankActive
	,BR.MasterSupplierActive
	,BR.BankName
	,BR.BankID
  FROM [CentralSupplierMaster_Prod].[dbo].[SafetyNetLogBatch] l
  inner join SafetyNetLogBatchV2Suppliers s on s.LogID=l.LogID
  inner join SafetyNetLogBatchV2BankAccounts b on b.SafetyNetLogBatchV2SupplierID=s.SafetyNetLogBatchV2SupplierID
  left join MDBankVerificationResponse mdr on mdr.Code=b.ReasonCode
  outer apply
  (
	select s.Name [Status1]
		,s.BankVerificationStatusID [Status1ID]
		,S2.MasterStatus2
		,s2.MasterStatus2ID
		,mb.IsActive [MasterBankActive]
		,si.IsActive [MasterSupplierActive]
		,mb.EditDate
		,mdb.Name [BankName]
		,mdb.BankID [BankID]
		from MasterBankAccount mb
		inner join MDBankVerificationStatus s on s.BankVerificationStatusID=mb.BankVerificationStatusID
		--inner join MDBankVerificationStatus s2 on s2.BankVerificationStatusID=mb.BankVerificationStatusID2
		inner join LinkMasterBankAccount lb on lb.MasterBankAccountID=mb.MasterBankAccountID
		inner join MasterSupplierIdentification si on si.MasterSupplierIdentificationID=lb.MasterSupplierIdentificationID
		left join MDBanks mdb on mdb.BankID=mb.BankID
	outer apply
	(
		select s.Name [MasterStatus2], s.BankVerificationStatusID [MasterStatus2ID] from MasterBankAccount b
		inner join MDBankVerificationStatus s on s.BankVerificationStatusID=b.BankVerificationStatusID2
		where b.MasterBankAccountID=mb.MasterBankAccountID
	)S2
	--outer apply
	--(
	--	select top 1 cast(r.ResponseDate as date) ResDate from MasterBankAccountVerificationResponse r
	--	where r.MasterBankAccountID=mb.MasterBankAccountID
	--	order by cast(r.ResponseDate as date) desc
	--)R1
	--outer apply
	--(
	--	select r.ResponseDate [RespDate], mdr.Name [RespCode] from MasterBankAccountVerificationResponse r
	--	inner join MDBankVerificationResponse mdr on mdr.BankVerificationResponseID=r.BankVerificationResponseID
	--	where r.MasterBankAccountID=mb.MasterBankAccountID
	--		and R1.ResDate = cast(r.ResponseDate as date)
	--		and mb.BankVerificationStatusID<>4
	--	--order by cast(r.ResponseDate as date) desc
	--)R2
	where mb.MasterBankAccountID=b.MasterBankID
  )BR
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane1', @value=N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[40] 4[20] 2[20] 3) )"
      End
      Begin PaneConfiguration = 1
         NumPanes = 3
         Configuration = "(H (1 [50] 4 [25] 3))"
      End
      Begin PaneConfiguration = 2
         NumPanes = 3
         Configuration = "(H (1 [50] 2 [25] 3))"
      End
      Begin PaneConfiguration = 3
         NumPanes = 3
         Configuration = "(H (4 [30] 2 [40] 3))"
      End
      Begin PaneConfiguration = 4
         NumPanes = 2
         Configuration = "(H (1 [56] 3))"
      End
      Begin PaneConfiguration = 5
         NumPanes = 2
         Configuration = "(H (2 [66] 3))"
      End
      Begin PaneConfiguration = 6
         NumPanes = 2
         Configuration = "(H (4 [50] 3))"
      End
      Begin PaneConfiguration = 7
         NumPanes = 1
         Configuration = "(V (3))"
      End
      Begin PaneConfiguration = 8
         NumPanes = 3
         Configuration = "(H (1[56] 4[18] 2) )"
      End
      Begin PaneConfiguration = 9
         NumPanes = 2
         Configuration = "(H (1 [75] 4))"
      End
      Begin PaneConfiguration = 10
         NumPanes = 2
         Configuration = "(H (1[66] 2) )"
      End
      Begin PaneConfiguration = 11
         NumPanes = 2
         Configuration = "(H (4 [60] 2))"
      End
      Begin PaneConfiguration = 12
         NumPanes = 1
         Configuration = "(H (1) )"
      End
      Begin PaneConfiguration = 13
         NumPanes = 1
         Configuration = "(V (4))"
      End
      Begin PaneConfiguration = 14
         NumPanes = 1
         Configuration = "(V (2))"
      End
      ActivePaneConfig = 0
   End
   Begin DiagramPane = 
      Begin Origin = 
         Top = -576
         Left = 0
      End
      Begin Tables = 
      End
   End
   Begin SQLPane = 
   End
   Begin DataPane = 
      Begin ParameterDefaults = ""
      End
   End
   Begin CriteriaPane = 
      Begin ColumnWidths = 11
         Column = 1440
         Alias = 900
         Table = 1170
         Output = 720
         Append = 1400
         NewValue = 1170
         SortType = 1350
         SortOrder = 1410
         GroupBy = 1350
         Filter = 1350
         Or = 1350
         Or = 1350
         Or = 1350
      End
   End
End
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vPMGLogTable'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=1 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vPMGLogTable'
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplier]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vSupplier]
AS
SELECT        msi.MasterSupplierIdentificationID, msi.SupplierNumber, msi.SupplierInactiveReason, msi.IsAssociated, msi.IsActive, msi.SupplierInactiveDate, msi.CreateUserID, msi.CreatedDate, msi.EditUserID, 
                         msi.EditDate, msi.SupplierRegistrationSecurityNumber, msi.HaveBankAccount, msi.SupplierStateID, msi.TmpExpiryDate, msi.TmpExtendReason, msd.MasterSupplierDetailID, 
                         msd.MasterSupplierIdentificationID AS Expr1, msd.SupplierClassificationID, msd.SupplierSubClassificationID, msd.GovernmentTypeID, msd.IDTypeID, msd.CountryOfOriginID, msd.BusinessStatusID, 
                         msd.LegalName, msd.TradingName, msd.SAIDNumber, msd.ForeignIDNumber, msd.ForeignPassportNumber, msd.WorkPermitNumber, msd.SACompanyNumber, msd.ForeignCompanyRegistrationNumber, 
                         msd.InternationalSecuritiesIdentificationNumber, msd.SATrustRegistrationNumber, msd.ForeignTrustRegistrationNumber, msd.AccountingOfficerInternalIdentificationNumber, msd.RegistrationDate, 
                         msd.CreatedUserID, msd.CreatedDate AS Expr2, msd.EditUserID AS Expr3, msd.EditDate AS Expr4, msd.IndustryClassificationID, msd.CIPCSuppliedTradingName, msd.DateOperationsStarted, 
                         msd.LastValidationDate, msd.NonProfitOrganisationNumber, mdsc.SupplierClassificationID AS Expr5, mdsc.Name AS SupplierClassification, mdsc.Code, mdsc.IsActive AS Expr6, mdsc.EffectiveDate, 
                         mdsc.AllowInternationalCell, mdsc.AllowInternationalID, mdssc.SupplierSubClassificationID AS Expr7, mdssc.Name AS SupplierSubClassification, mdssc.Code AS Expr9, mdssc.IsActive AS Expr10, 
                         mdssc.EffectiveDate AS Expr11, mdssc.AllowInternationalCell AS Expr12, mdssc.AllowInternationalID AS Expr13, mdgt.GovernmentTypeID AS Expr14, mdgt.Code AS Expr15, mdgt.Name AS GovernmentType, 
                         mdgt.IsActive AS Expr17, mdgt.EffectiveDate AS Expr18, mdi.IDTypeID AS Expr19, mdi.Name AS IDType, mdi.Code AS Expr21, mdi.IsActive AS Expr22, mdi.EffectiveDate AS Expr23, 
                         mdbs.BusinessStatusID AS Expr24, mdbs.Name AS BusinessStatus, mdbs.Code AS Expr26, mdbs.IsActive AS Expr27, mdbs.EffectiveDate AS Expr28, mdbs.Impact, mdic.IndustryClassificationID AS Expr29, 
                         mdic.Code AS Expr30, mdic.Name AS IndustryClassification, mdic.IsActive AS Expr32, mdic.EffectiveDate AS Expr33, eomonth(msi.CreatedDate) AS [Create EOM]
FROM            dbo.MasterSupplierIdentification AS msi INNER JOIN
                         dbo.MasterSupplierDetail AS msd ON msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID INNER JOIN
                         dbo.MDSupplierClassification AS mdsc ON mdsc.SupplierClassificationID = msd.SupplierClassificationID INNER JOIN
                         dbo.MDSupplierSubClassification AS mdssc ON mdssc.SupplierSubClassificationID = msd.SupplierSubClassificationID INNER JOIN
                         dbo.MDGovernmentType AS mdgt ON mdgt.GovernmentTypeID = msd.GovernmentTypeID INNER JOIN
                         dbo.MDIDType AS mdi ON mdi.IDTypeID = msd.IDTypeID LEFT OUTER JOIN
                         dbo.MDBusinessStatus AS mdbs ON mdbs.BusinessStatusID = msd.BusinessStatusID INNER JOIN
                         dbo.MDIndustryClassification AS mdic ON mdic.IndustryClassificationID = msd.IndustryClassificationID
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
         Top = 0
         Left = 0
      End
      Begin Tables = 
         Begin Table = "msi"
            Begin Extent = 
               Top = 6
               Left = 38
               Bottom = 136
               Right = 319
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "msd"
            Begin Extent = 
               Top = 138
               Left = 38
               Bottom = 268
               Right = 379
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "mdsc"
            Begin Extent = 
               Top = 270
               Left = 38
               Bottom = 400
               Right = 251
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "mdssc"
            Begin Extent = 
               Top = 402
               Left = 38
               Bottom = 532
               Right = 271
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "mdgt"
            Begin Extent = 
               Top = 534
               Left = 38
               Bottom = 664
               Right = 230
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "mdi"
            Begin Extent = 
               Top = 270
               Left = 289
               Bottom = 400
               Right = 459
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "mdbs"
            Begin Extent = 
               Top = 534
               Left = 268
               Bottom = 664
               Right = 445
            End
            DisplayFlags = 280
            TopColumn ' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplier'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane2', @value=N'= 0
         End
         Begin Table = "mdic"
            Begin Extent = 
               Top = 666
               Left = 38
               Bottom = 796
               Right = 251
            End
            DisplayFlags = 280
            TopColumn = 0
         End
      End
   End
   Begin SQLPane = 
   End
   Begin DataPane = 
      Begin ParameterDefaults = ""
      End
      Begin ColumnWidths = 9
         Width = 284
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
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
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplier'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=2 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplier'
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierContact]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vSupplierContact]
AS
SELECT        dbo.vSupplierAddress.SupplierNumber, dbo.MasterSupplierDetail.TradingName, dbo.MasterSupplierDetail.LegalName, dbo.MasterContact.WebsiteAddress, dbo.vSupplierAddress.ProvinceName, 
                         dbo.MasterContact.IsPreferred, dbo.MasterContact.Name, dbo.MasterContact.Surname, dbo.MasterContact.SAIDNumber, dbo.MasterContact.EmailAddress, dbo.MasterContact.TelephoneNumber, 
                         dbo.MasterContact.CellphoneNumber, dbo.MasterContact.IsActive
FROM            dbo.vSupplierAddress INNER JOIN
                         dbo.LinkMasterSupplierContact INNER JOIN
                         dbo.MasterContact ON dbo.LinkMasterSupplierContact.MasterContactID = dbo.MasterContact.MasterContactID ON 
                         dbo.vSupplierAddress.MasterSupplierIdentificationID = dbo.LinkMasterSupplierContact.MasterSupplierID INNER JOIN
                         dbo.MasterSupplierDetail ON dbo.vSupplierAddress.MasterSupplierIdentificationID = dbo.MasterSupplierDetail.MasterSupplierDetailID
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane1', @value=N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[21] 4[40] 2[20] 3) )"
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
         Begin Table = "vSupplierAddress"
            Begin Extent = 
               Top = 0
               Left = 38
               Bottom = 252
               Right = 287
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MasterContact"
            Begin Extent = 
               Top = 0
               Left = 743
               Bottom = 287
               Right = 1020
            End
            DisplayFlags = 280
            TopColumn = 9
         End
         Begin Table = "LinkMasterSupplierContact"
            Begin Extent = 
               Top = 0
               Left = 414
               Bottom = 192
               Right = 593
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MasterSupplierDetail"
            Begin Extent = 
               Top = 0
               Left = 1041
               Bottom = 287
               Right = 1304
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
   End
   Begin CriteriaPane = 
      Begin ColumnWidths = 11
         Column = 3540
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
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierContact'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=1 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierContact'
GO

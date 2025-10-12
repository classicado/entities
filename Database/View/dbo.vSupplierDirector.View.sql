USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierDirector]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vSupplierDirector]
AS
SELECT DISTINCT msi.SupplierNumber, msi.MasterSupplierIdentificationID, msd.LegalName, mo.Name, mo.Surname, mo.CellphoneNumber, mo.Email, mo.SAIDNumber, Recur.Count
FROM            MasterSupplierIdentification MSI INNER JOIN
                         mastersupplierdetail msd ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID INNER JOIN
                         LinkMasterSupplierOwnership LO ON LO.MasterSupplierID = MSI.MasterSupplierIdentificationID INNER JOIN
                         MasterOwnership MO ON MO.MasterOwnershipID = LO.MasterOwnershipID OUTER apply
                             (SELECT        MO1.SAIDNumber, COUNT(*) [Count]
                               FROM            MasterSupplierIdentification MSI1 INNER JOIN
                                                         LinkMasterSupplierOwnership LO1 ON LO1.MasterSupplierID = MSI1.MasterSupplierIdentificationID INNER JOIN
                                                         MasterOwnership MO1 ON MO1.MasterOwnershipID = LO1.MasterOwnershipID
                               WHERE        MO1.IDTypeID = 1 AND mo1.SAIDNumber = mo.SAIDNumber AND mo.SAIDNumber IS NOT NULL AND mo.SAIDNumber <> ''''
                               GROUP BY MO1.SAIDNumber/*order by mo1.SAIDNumber*/ ) Recur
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
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierDirector'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=1 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierDirector'
GO

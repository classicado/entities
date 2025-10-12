USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierGovernmentEmployeeDirSIOrder]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vSupplierGovernmentEmployeeDirSIOrder]
AS
SELECT        vd.SupplierNumber, vd.LegalName, vd.Tradingname, vd.[SupplierClassification], vd.[SupplierClassificationID], vd.[SupplierSubClassification], vd.[SupplierSubClassificationID], vd.[GovernmentType], 
                         vd.[GovernmentTypeID], vd.Name + ' ' + vd.Surname[Name/LegalName], vd.SAIDNumber, LastValidationDate, Department, 
                         CASE WHEN Department LIKE 'National:%' THEN 'National Departments' WHEN Department LIKE 'Eastern Cape:%' OR
                         Department LIKE 'Free State:%' OR
                         Department LIKE 'Gauteng:%' OR
                         Department LIKE 'KwaZulu-Natal:%' OR
                         Department LIKE 'Limpopo:%' OR
                         Department LIKE 'Mpumalanga:%' OR
                         Department LIKE 'North West:%' OR
                         Department LIKE 'Northern Cape:%' OR
                         Department LIKE 'Western Cape:%' THEN 'Provincial Departments' WHEN Department LIKE '%Metropol%' OR
                         Department LIKE 'City of Johannesburg Municipality' THEN 'Metropolitan' WHEN Department LIKE '%EC%Municipal%' THEN 'Municipal - Eastern Cape ' WHEN Department LIKE '%LP%Municipal%' THEN 'Municipal - Limpopo'
                          WHEN Department LIKE '%KZ%Municipal%' THEN 'Municipal - KwaZulu Natal' WHEN Department LIKE '%NW%Municipal%' THEN 'Municipal - North West' WHEN Department LIKE '%MP%Municipal%' THEN 'Municipal - Mpumalanga'
                          WHEN Department LIKE '%GP%Municipal%' THEN 'Municipal - Gauteng' WHEN Department LIKE '%WC%Municipal%' THEN 'Municipal - Westen Cape' WHEN Department LIKE '%FS%Municipal%' THEN 'Municipal - Free State'
                          WHEN Department LIKE '%NC%Municipal%' THEN 'Municipal - Northern Cape' /*when h.Department like '%Municipal%' then 'Municipal'*/ ELSE 'SOE' END Province, 
                         CASE WHEN Department LIKE 'National:%' THEN 'National Departments' WHEN Department LIKE 'Eastern Cape:%' THEN 'Provincial - Eastern Cape' WHEN Department LIKE 'Free State:%' THEN 'Provincial - Free State'
                          WHEN Department LIKE 'Gauteng:%' THEN 'Provincial - Gauteng' WHEN Department LIKE 'KwaZulu-Natal:%' THEN 'Provincial - KwaZulu-Natal' WHEN Department LIKE 'Limpopo:%' THEN 'Provincial - Limpopo' WHEN
                          Department LIKE 'Mpumalanga:%' THEN 'Provincial - Mpumalanga' WHEN Department LIKE 'North West:%' THEN 'Provincial - North West' WHEN Department LIKE 'Northern Cape:%' THEN 'Provincial - Northern Cape'
                          WHEN Department LIKE 'Western Cape:%' THEN 'Provincial - Western Cape' WHEN Department LIKE '%Metropol%' OR
                         Department LIKE 'City of Johannesburg Municipality' THEN 'Metropolitan' WHEN Department LIKE '%Municipal%' THEN 'Municipal' ELSE 'SOE' END [Employer Type Alternative]/*	end Province*/ , 
                         mo.OrderNumber, mo.OrderDate, mo.TotalOrderAmount, g.Name[DepartmentOrderName], CASE WHEN vd.[SupplierClassificationID] = 5 OR
                         vd.[SupplierClassificationID] = 6 OR
                         vd.[SupplierSubClassificationID] = 15 THEN 'Is OoS Type' ELSE 'Is NOT OoS Type' END [OoSType], vd.MasterOwnershipID[DirSIID], 'SupplierDirector' [CSDSubset]
FROM            vSupplierDirectorFlag vd LEFT JOIN
                         MasterSupplierOrders mo ON mo.SupplierNumber = vd.SupplierNumber LEFT JOIN
                         MDGovernmentType g ON g.GovernmentTypeID = mo.GovernmentTypeID
/*order by g.Name desc*/ UNION
SELECT        /*top 100 */ vd.SupplierNumber, vd.LegalName, vd.Tradingname, vd.[SupplierClassification], vd.[SupplierClassificationID], vd.[SupplierSubClassification], vd.[SupplierSubClassificationID], vd.[GovernmentType], 
                         vd.[GovernmentTypeID], vd.LegalName[Name/LegalName], vd.SAIDNumber, LastValidationDate, Department, 
                         CASE WHEN Department LIKE 'National:%' THEN 'National Departments' WHEN Department LIKE 'Eastern Cape:%' OR
                         Department LIKE 'Free State:%' OR
                         Department LIKE 'Gauteng:%' OR
                         Department LIKE 'KwaZulu-Natal:%' OR
                         Department LIKE 'Limpopo:%' OR
                         Department LIKE 'Mpumalanga:%' OR
                         Department LIKE 'North West:%' OR
                         Department LIKE 'Northern Cape:%' OR
                         Department LIKE 'Western Cape:%' THEN 'Provincial Departments' WHEN Department LIKE '%Metropol%' OR
                         Department LIKE 'City of Johannesburg Municipality' THEN 'Metropolitan' WHEN Department LIKE '%EC%Municipal%' THEN 'Municipal - Eastern Cape ' WHEN Department LIKE '%LP%Municipal%' THEN 'Municipal - Limpopo'
                          WHEN Department LIKE '%KZ%Municipal%' THEN 'Municipal - KwaZulu Natal' WHEN Department LIKE '%NW%Municipal%' THEN 'Municipal - North West' WHEN Department LIKE '%MP%Municipal%' THEN 'Municipal - Mpumalanga'
                          WHEN Department LIKE '%GP%Municipal%' THEN 'Municipal - Gauteng' WHEN Department LIKE '%WC%Municipal%' THEN 'Municipal - Westen Cape' WHEN Department LIKE '%FS%Municipal%' THEN 'Municipal - Free State'
                          WHEN Department LIKE '%NC%Municipal%' THEN 'Municipal - Northern Cape' /*when h.Department like '%Municipal%' then 'Municipal'*/ ELSE 'SOE' END Province, 
                         CASE WHEN Department LIKE 'National:%' THEN 'National Departments' WHEN Department LIKE 'Eastern Cape:%' THEN 'Provincial - Eastern Cape' WHEN Department LIKE 'Free State:%' THEN 'Provincial - Free State'
                          WHEN Department LIKE 'Gauteng:%' THEN 'Provincial - Gauteng' WHEN Department LIKE 'KwaZulu-Natal:%' THEN 'Provincial - KwaZulu-Natal' WHEN Department LIKE 'Limpopo:%' THEN 'Provincial - Limpopo' WHEN
                          Department LIKE 'Mpumalanga:%' THEN 'Provincial - Mpumalanga' WHEN Department LIKE 'North West:%' THEN 'Provincial - North West' WHEN Department LIKE 'Northern Cape:%' THEN 'Provincial - Northern Cape'
                          WHEN Department LIKE 'Western Cape:%' THEN 'Provincial - Western Cape' WHEN Department LIKE '%Metropol%' OR
                         Department LIKE 'City of Johannesburg Municipality' THEN 'Metropolitan' WHEN Department LIKE '%Municipal%' THEN 'Municipal' ELSE 'SOE' END [Employer Type Alternative], mo.OrderNumber, mo.OrderDate, 
                         mo.TotalOrderAmount, g.Name[DepartmentOrderName], CASE WHEN vd.[SupplierClassificationID] = 5 OR
                         vd.[SupplierClassificationID] = 6 OR
                         vd.[SupplierSubClassificationID] = 15 THEN 'Is OoS Type' ELSE 'Is NOT OoS Type' END [OoSType], vd.MasterSupplierIdentificationID[DirSIID], 'SupplierIdentification' [CSDSubset]
FROM            vSupplierSIFlag vd LEFT JOIN
                         MasterSupplierOrders mo ON mo.SupplierNumber = vd.SupplierNumber LEFT JOIN
                         MDGovernmentType g ON g.GovernmentTypeID = mo.GovernmentTypeID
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
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierGovernmentEmployeeDirSIOrder'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=1 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierGovernmentEmployeeDirSIOrder'
GO

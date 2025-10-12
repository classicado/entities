USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierDetailExtended]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/* =============================================
 Author:		Jacques Blom
 Create date: 2020-11-03
 Description:	View of supplier details and type
 =============================================*/
CREATE VIEW [dbo].[vSupplierDetailExtended]
AS
SELECT        dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterSupplierIdentification.MasterSupplierIdentificationID, dbo.MasterSupplierIdentification.IsActive, dbo.MasterSupplierIdentification.IsAssociated, 
                         CONVERT(date, dbo.MasterSupplierIdentification.CreatedDate) AS CreateDate, CONVERT(date, dbo.MasterSupplierIdentification.EditDate) AS EditDate, dbo.MDIDType.Name AS IDTypeName, 
                         dbo.MDSupplierClassification.SupplierClassificationID, dbo.MDSupplierClassification.Name AS SupplierClassificationName, dbo.MDSupplierSubClassification.SupplierSubClassificationID, 
                         dbo.MDSupplierSubClassification.Name AS SupplierSubClassificationName, bs.Name AS BusinessStatus, dbo.MasterSupplierDetail.SACompanyNumber, dbo.MasterSupplierDetail.LegalName, 
                         dbo.MasterSupplierDetail.TradingName, dbo.MasterSupplierDetail.SAIDNumber, dbo.MasterSupplierDetail.ForeignIDNumber, dbo.MasterSupplierDetail.ForeignPassportNumber, 1 AS Count, 
                         CASE WHEN mdt.Code = '00' THEN 'Not Applicable' WHEN mdt.Code = '01' THEN 'EME' WHEN mdt.Code = '02' THEN 'QSE' WHEN mdt.Code = '03' THEN 'GE' END AS [Annual Turnover], 
                         dbo.MasterSupplierDetail.SACompanyNumber + ' - ' + dbo.MasterSupplierDetail.LegalName AS CIPCLegal, dbo.MasterSupplierIdentification.SupplierInactiveDate, dbo.MasterSupplierDetail.GovernmentTypeID, 
                         dbo.MDGovernmentType.Name AS GovernmentType, dbo.MasterSupplierDetail.ForeignCompanyRegistrationNumber, dbo.MasterSupplierDetail.RegistrationDate, 
                         dbo.MasterSupplierDetail.IndustryClassificationID, dbo.MasterSupplierDetail.OoSIDNumber, dbo.MasterSupplierDetail.LastValidationDate, dbo.MasterAddress.CountryID, dbo.MDCountry.Name AS CountryName, 
                         dbo.MasterAddress.ProvinceID, dbo.MDProvince.Name AS ProvinceName, dbo.MasterAddress.MunicipalityID, dbo.MDMunicipality.Name AS MunicipalityName, dbo.MDMunicipality.DistrictID, 
                         dbo.MDDistrict.Name AS DistrictName, dbo.MDCity.CityID, dbo.MDCity.Name AS CityName, dbo.MasterAddress.SuburbID, dbo.MDSuburb.Name AS SuburbName, 
                         dbo.MDIndustryClassification.Name AS IndustryClassificationName
FROM            dbo.MDSuburb RIGHT OUTER JOIN
                         dbo.MDCity ON dbo.MDSuburb.CityID = dbo.MDCity.CityID RIGHT OUTER JOIN
                         dbo.MDSupplierSubClassification RIGHT OUTER JOIN
                         dbo.MDIndustryClassification RIGHT OUTER JOIN
                         dbo.MDGovernmentType INNER JOIN
                         dbo.MasterSupplierDetail ON dbo.MDGovernmentType.GovernmentTypeID = dbo.MasterSupplierDetail.GovernmentTypeID ON 
                         dbo.MDIndustryClassification.IndustryClassificationID = dbo.MasterSupplierDetail.IndustryClassificationID ON 
                         dbo.MDSupplierSubClassification.SupplierSubClassificationID = dbo.MasterSupplierDetail.SupplierSubClassificationID RIGHT OUTER JOIN
                         dbo.MasterSupplierIdentification LEFT OUTER JOIN
                         dbo.MasterAddress RIGHT OUTER JOIN
                         dbo.LinkMasterSupplierAddress ON dbo.MasterAddress.MasterAddressID = dbo.LinkMasterSupplierAddress.MasterAddressID ON 
                         dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.LinkMasterSupplierAddress.MasterSupplierID ON 
                         dbo.MasterSupplierDetail.MasterSupplierIdentificationID = dbo.MasterSupplierIdentification.MasterSupplierIdentificationID LEFT OUTER JOIN
                         dbo.MDIDType ON dbo.MasterSupplierDetail.IDTypeID = dbo.MDIDType.IDTypeID LEFT OUTER JOIN
                         dbo.MDSupplierClassification ON dbo.MasterSupplierDetail.SupplierClassificationID = dbo.MDSupplierClassification.SupplierClassificationID LEFT OUTER JOIN
                         dbo.MDBBBEETotalAnnualTurnover AS MDT ON dbo.MasterSupplierDetail.TotalAnnualTurnoverID = MDT.TotalAnnualTurnoverID LEFT OUTER JOIN
                         dbo.MDBusinessStatus AS bs ON dbo.MasterSupplierDetail.BusinessStatusID = bs.BusinessStatusID ON dbo.MDSuburb.SuburbID = dbo.MasterAddress.SuburbID LEFT OUTER JOIN
                         dbo.MDDistrict RIGHT OUTER JOIN
                         dbo.MDMunicipality ON dbo.MDDistrict.DistrictID = dbo.MDMunicipality.DistrictID ON dbo.MasterAddress.MunicipalityID = dbo.MDMunicipality.MunicipalityID LEFT OUTER JOIN
                         dbo.MDCountry ON dbo.MasterAddress.CountryID = dbo.MDCountry.CountryID LEFT OUTER JOIN
                         dbo.MDProvince ON dbo.MasterAddress.ProvinceID = dbo.MDProvince.ProvinceID
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane1', @value=N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[50] 4[27] 2[13] 3) )"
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
         Top = -840
         Left = 0
      End
      Begin Tables = 
         Begin Table = "bs"
            Begin Extent = 
               Top = 308
               Left = 1040
               Bottom = 438
               Right = 1217
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MasterSupplierIdentification"
            Begin Extent = 
               Top = 20
               Left = 615
               Bottom = 255
               Right = 896
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MasterSupplierDetail"
            Begin Extent = 
               Top = 19
               Left = 936
               Bottom = 276
               Right = 1277
            End
            DisplayFlags = 280
            TopColumn = 22
         End
         Begin Table = "MDIDType"
            Begin Extent = 
               Top = 281
               Left = 1325
               Bottom = 411
               Right = 1495
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MasterAddress"
            Begin Extent = 
               Top = 386
               Left = 462
               Bottom = 516
               Right = 640
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDSuburb"
            Begin Extent = 
               Top = 498
               Left = 38
               Bottom = 628
               Right = 208
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDCity"
            Begin Extent = 
               Top = 534
               Left = 246
               Bottom = 664
               Right = 416' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierDetailExtended'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane2', @value=N'
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDDistrict"
            Begin Extent = 
               Top = 630
               Left = 38
               Bottom = 760
               Right = 208
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDMunicipality"
            Begin Extent = 
               Top = 666
               Left = 246
               Bottom = 796
               Right = 416
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDCountry"
            Begin Extent = 
               Top = 762
               Left = 38
               Bottom = 892
               Right = 208
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDProvince"
            Begin Extent = 
               Top = 798
               Left = 246
               Bottom = 928
               Right = 416
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDSupplierClassification"
            Begin Extent = 
               Top = 804
               Left = 771
               Bottom = 934
               Right = 984
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDT"
            Begin Extent = 
               Top = 1062
               Left = 38
               Bottom = 1192
               Right = 251
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "LinkMasterSupplierAddress"
            Begin Extent = 
               Top = 192
               Left = 276
               Bottom = 288
               Right = 455
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDGovernmentType"
            Begin Extent = 
               Top = 305
               Left = 708
               Bottom = 435
               Right = 900
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDSupplierSubClassification"
            Begin Extent = 
               Top = 956
               Left = 1136
               Bottom = 1086
               Right = 1369
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "MDIndustryClassification"
            Begin Extent = 
               Top = 933
               Left = 462
               Bottom = 1063
               Right = 709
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
         Column = 2385
         Alias = 2700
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
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierDetailExtended'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=2 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierDetailExtended'
GO

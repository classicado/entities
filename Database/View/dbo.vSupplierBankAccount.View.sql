USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierBankAccount]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vSupplierBankAccount]
AS
SELECT        dbo.MasterSupplierIdentification.MasterSupplierIdentificationID, dbo.MasterSupplierIdentification.IsActive[SupplierActive], dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterBankAccount.BankName, 
                         dbo.MasterBankAccount.BranchNumber, dbo.MasterBankAccount.BranchName/*, dbo.MasterBankAccount.AccountNumber*/ , STUFF(dbo.MasterBankAccount.AccountNumber, 1, 5, 'xxxxx') AccountNumber, dbo.MasterBankAccount.AccountNumber AS FullAccountNumber,
                         dbo.MasterBankAccount.AccountHolder, dbo.MasterBankAccount.IsPreferredAccount, dbo.MasterBankAccount.IsActive, dbo.MasterBankAccount.CreatedUserID, dbo.MasterBankAccount.CreatedDate, 
                         dbo.MasterBankAccount.EditUserID, dbo.MasterBankAccount.EditDate EditDateTime, dbo.MasterBankAccount.BankVerificationDate, dbo.MasterBankAccount.BankID, 
                         dbo.MasterBankAccount.IsForeignBankAccount, dbo.MasterBankAccount.AddressLine1, dbo.MasterBankAccount.AddressLine2, dbo.MasterBankAccount.CountryID, dbo.MasterBankAccount.PostalCode, 
                         dbo.MasterBankAccount.FirstName, dbo.MasterBankAccount.Initials, dbo.MasterBankAccount.LastName, dbo.MasterBankAccount.Title, dbo.MDBankVerificationStatus.Name AS BankVerificationStatusName, 
                         dbo.MasterBankAccount.MasterBankAccountID, DATEDIFF(Day, dbo.MasterBankAccount.EditDate, GETDATE()) AS DaysOld, dbo.MDSupplierClassification.Name AS SupplierType, 
                         dbo.MDSupplierSubClassification.Name AS SupplierSubType, CONVERT(date, dbo.MasterSupplierIdentification.EditDate) EditDate, dbo.MasterBankAccount.IsIdentifierLinkedAtBank, 
                         dbo.MasterSupplierDetail.SACompanyNumber, dbo.MasterSupplierDetail.SAIDNumber, dbo.MasterSupplierDetail.SATrustRegistrationNumber, dbo.MasterSupplierDetail.NonProfitOrganisationNumber, 
                         dbo.MasterSupplierDetail.ForeignPassportNumber, dbo.MasterSupplierDetail.ForeignIDNumber, dbo.MasterSupplierDetail.ForeignCompanyRegistrationNumber, g.Name[GovernmentType], 
                         BS2.Name BankVerificationStatus2Name, RESPONSE.Response, RESPONSE.ResponseDate, dbo.MasterSupplierDetail.OoSIDNumber, dbo.MasterBankAccount.IsPersonalAccount, 
                         dbo.MasterSupplierDetail.LegalName, dbo.MasterSupplierDetail.TradingName
FROM            dbo.MDSupplierClassification INNER JOIN
                         dbo.MasterSupplierIdentification INNER JOIN
                         dbo.MasterSupplierDetail ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.MasterSupplierDetail.MasterSupplierIdentificationID INNER JOIN
                         dbo.LinkMasterBankAccount ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.LinkMasterBankAccount.MasterSupplierIdentificationID INNER JOIN
                         dbo.MasterBankAccount ON dbo.LinkMasterBankAccount.MasterBankAccountID = dbo.MasterBankAccount.MasterBankAccountID ON 
                         dbo.MDSupplierClassification.SupplierClassificationID = dbo.MasterSupplierDetail.SupplierClassificationID INNER JOIN
                         dbo.MDSupplierSubClassification ON dbo.MasterSupplierDetail.SupplierSubClassificationID = dbo.MDSupplierSubClassification.SupplierSubClassificationID INNER JOIN
                         MDGovernmentType g ON g.GovernmentTypeID = MasterSupplierDetail.GovernmentTypeID LEFT OUTER JOIN
                         dbo.MDBankVerificationStatus ON dbo.MasterBankAccount.BankVerificationStatusID = dbo.MDBankVerificationStatus.BankVerificationStatusID LEFT JOIN
                         dbo.MDBankVerificationStatus BS2 ON dbo.MasterBankAccount.BankVerificationStatusID2 = BS2.BankVerificationStatusID OUTER apply
                             (SELECT        TOP 1 mdr.Name[Response], r.ResponseDate
                               FROM            MasterBankAccountVerificationResponse r INNER JOIN
                                                         MDBankVerificationResponse mdr ON mdr.BankVerificationResponseID = r.BankVerificationResponseID
                               WHERE        r.MasterBankAccountID = dbo.MasterBankAccount.MasterBankAccountID
                               ORDER BY r.ResponseDate DESC) RESPONSE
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
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierBankAccount'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=1 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'vSupplierBankAccount'
GO

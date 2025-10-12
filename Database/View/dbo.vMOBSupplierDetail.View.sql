USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vMOBSupplierDetail]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[vMOBSupplierDetail]
AS
SELECT        dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterSupplierIdentification.IsActive, dbo.MasterSupplierIdentification.IsAssociated, 
convert(date,dbo.MasterSupplierIdentification.CreatedDate) [CreateDate], 
                         convert(date,dbo.MasterSupplierIdentification.EditDate) [EditDate], dbo.MDIDType.Name AS IDTypeName, dbo.MDSupplierClassification.Name AS SupplierClassificationName
						 ,bs.Name [BusinessStatus], dbo.MasterSupplierDetail.SACompanyNumber, dbo.MasterSupplierDetail.LegalName, dbo.MasterSupplierDetail.TradingName
						 ,dbo.MasterSupplierDetail.SAIDNumber
						 ,dbo.MasterSupplierDetail.ForeignIDNumber
						 ,dbo.MasterSupplierDetail.ForeignPassportNumber
						 ,1 as [Count]
FROM            dbo.MasterSupplierIdentification INNER JOIN
                         dbo.MasterSupplierDetail ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.MasterSupplierDetail.MasterSupplierIdentificationID INNER JOIN
                         dbo.MDIDType ON dbo.MasterSupplierDetail.IDTypeID = dbo.MDIDType.IDTypeID INNER JOIN
                         dbo.MDSupplierClassification ON dbo.MasterSupplierDetail.SupplierClassificationID = dbo.MDSupplierClassification.SupplierClassificationID
left join MDBusinessStatus bs on bs.BusinessStatusID=dbo.MasterSupplierDetail.BusinessStatusID
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vSupplierDetail]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO




-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 2016-10-01
-- Description:	View of supplier details and type
-- =============================================

CREATE VIEW [dbo].[vSupplierDetail]
AS
SELECT        dbo.MasterSupplierIdentification.SupplierNumber, dbo.MasterSupplierIdentification.IsActive, dbo.MasterSupplierIdentification.IsAssociated, 
convert(date,dbo.MasterSupplierIdentification.CreatedDate) [CreateDate], 
                         convert(date,dbo.MasterSupplierIdentification.EditDate) [EditDate], dbo.MDIDType.Name AS IDTypeName, dbo.MDSupplierClassification.Name AS SupplierClassificationName
						 ,bs.Name [BusinessStatus], dbo.MasterSupplierDetail.SACompanyNumber, dbo.MasterSupplierDetail.LegalName, dbo.MasterSupplierDetail.TradingName
						 ,dbo.MasterSupplierDetail.SAIDNumber
						 ,dbo.MasterSupplierDetail.ForeignIDNumber
						 ,dbo.MasterSupplierDetail.ForeignPassportNumber
						 ,1 as [Count]
						 ,case when mdt.Code='00' then 'Not Applicable'
								when mdt.Code='01' then 'EME'
								when mdt.Code='02' then 'QSE'
								when mdt.Code='03' then 'GE' end [Annual Turnover]
						,dbo.MasterSupplierDetail.SACompanyNumber + ' - ' + dbo.MasterSupplierDetail.LegalName [CIPCLegal]
FROM            dbo.MasterSupplierIdentification 
		INNER JOIN dbo.MasterSupplierDetail ON dbo.MasterSupplierIdentification.MasterSupplierIdentificationID = dbo.MasterSupplierDetail.MasterSupplierIdentificationID 
		INNER JOIN dbo.MDIDType ON dbo.MasterSupplierDetail.IDTypeID = dbo.MDIDType.IDTypeID 
		INNER JOIN dbo.MDSupplierClassification ON dbo.MasterSupplierDetail.SupplierClassificationID = dbo.MDSupplierClassification.SupplierClassificationID
		left JOIN DBO.MDBBBEETotalAnnualTurnover MDT ON MDT.TotalAnnualTurnoverID=dbo.MasterSupplierDetail.TotalAnnualTurnoverID
		left join MDBusinessStatus bs on bs.BusinessStatusID=dbo.MasterSupplierDetail.BusinessStatusID

GO

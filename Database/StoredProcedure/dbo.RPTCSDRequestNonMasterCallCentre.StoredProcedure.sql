USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDRequestNonMasterCallCentre]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[RPTCSDRequestNonMasterCallCentre]

AS
	BEGIN
	IF OBJECT_ID('tempdb..#RequestNonMaster') IS NOT NULL
				DROP TABLE #RequestNonMaster;

				SET transaction isolation level read uncommitted;

SELECT
       CASE WHEN SD.LegalName = '' THEN SD.TradingName ELSE SD.LegalName END AS LegalName,
       SI.SupplierRequestNumber,
       RC.CellphoneNumber,
       RC.EmailAddress,
       RC.Name,
       RC.Surname,
	   SI.ImportedFrom,
	   SI.EditDate
INTO #RequestNonMaster
FROM 
       dbo.[RequestSupplierIdentification] SI WITH(NOLOCK) 
       INNER JOIN RequestSupplierDetail SD WITH(NOLOCK) 
              ON SD.RequestSupplierIdentificationID = SI.RequestSupplierIdentificationID
       INNER JOIN LinkRequestSupplierContact LRSC WITH(NOLOCK) 
              ON LRSC.RequestSupplierIdentificationID = SI.RequestSupplierIdentificationID
       INNER JOIN RequestContact RC WITH(NOLOCK) 
              ON RC.RequestContactID = LRSC.RequestContactID
              AND RC.IsActive = 1
              AND RC.IsPreferred = 1
WHERE 
       [MasterSupplierIdentificationID] = 0
       AND (SD.SACompanyNumber not in (Select SACompanyNumber from MasterSupplierDetail WITH(NOLOCK)  where isnull(SACompanyNumber,'')='') or isnull(SD.SACompanyNumber,'')='') 
       AND (SD.SAIDNumber not in (Select SAIDNumber from MasterSupplierDetail WITH(NOLOCK)  where isnull(SAIDNumber, '') = '' ) or isnull(SD.SAIDNumber, '') = '')
       AND (SD.ForeignCompanyRegistrationNumber not in (Select ForeignCompanyRegistrationNumber from MasterSupplierDetail WITH(NOLOCK)  where isnull(ForeignCompanyRegistrationNumber,'')='') or isnull(SD.ForeignCompanyRegistrationNumber,'')='') 
       AND (SD.ForeignIDNumber not in (Select ForeignIDNumber from MasterSupplierDetail WITH(NOLOCK)  where isnull(ForeignIDNumber,'')='') or isnull(SD.ForeignIDNumber,'')='') 
       AND (SD.ForeignPassportNumber not in (Select ForeignPassportNumber from MasterSupplierDetail WITH(NOLOCK)  where isnull(ForeignPassportNumber,'')='') or isnull(SD.ForeignPassportNumber,'')='')


select  DISTINCT LegalName,
       CellphoneNumber,
       EmailAddress,
       Name,
       Surname,ImportedFrom,MAX(EditDate) AS EditDate
from  #RequestNonMaster 
GROUP BY  LegalName,
       CellphoneNumber,
       EmailAddress,
       Name,
       Surname,ImportedFrom
order by ImportedFrom,EditDate,LegalName,
       CellphoneNumber,
       EmailAddress,
       Name,
       Surname

	   	IF OBJECT_ID('tempdb..#RequestNonMaster') IS NOT NULL
				DROP TABLE #RequestNonMaster;

    END
GO

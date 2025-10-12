USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[KnowSystemSubmitDuplicateCheck]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get To know the Supplie rIdentification Duplicate CheckS
-- =======================================================================

CREATE PROCEDURE [dbo].[KnowSystemSubmitDuplicateCheck]

AS
BEGIN
	SET NOCOUNT ON;

	SELECT   a.LinkIndicatorID
			,c.Name as SupplierClassification
			,d.name as SupplierSubClassification     
			,e.name as GovernmentType
			,a.SupplierSubClassification
			,a.SAIDNumber 
			,a.ForeignIDNumber   
			,a.ForeignPassportNumber 
			,a.WorkPermitNumber    
			,a.SACompanyOrCCRegNumber  
			,a.ForeignCompanyRegNumber 
			,a.InternationalSecuritiesIdentificationNumber  
			,a.SATrustRegNumber  
			,a.ForeignTrustRegNumber   
			,a.LegalName  
			,a.DuplicateNotification    
	FROM	 SystemDuplicateIndicator a
INNER JOIN  [dbo].[LinkIndicator] b
	  ON    a.[LinkIndicatorID]  = b.linkIndicatorID
INNER JOIN  MDSupplierClassification c
	  ON    b.SupplierClassificationID = c.SupplierClassificationID
INNER JOIN  MDSupplierSubClassification d
	  ON    b.SupplierSubClassificationID = d.SupplierSubClassificationID
INNER JOIN  MDGovernmentType e
	  ON    e.GovernmentTypeID = b.GovernmentTypeID
ORDER BY    a.LinkIndicatorID asc


END

GO

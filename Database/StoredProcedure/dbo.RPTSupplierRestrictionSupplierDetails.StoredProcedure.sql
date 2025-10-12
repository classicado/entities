USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierRestrictionSupplierDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Hlayiseka
-- Description:	RPTSupplierRestrictionSupplierDetails
-- =============================================
CREATE PROCEDURE [dbo].[RPTSupplierRestrictionSupplierDetails]
(
	@supplierRestrictionId varchar(200)
)
AS
BEGIN

	select  Top 1
		srl.SupplierNumber
		,srl.LegalName
		,srl.TradingName
		,srl.SupplierType
		,srl.SupplierSubType
		,id.Name AS IdType
		,srl.IdentificationNumber

from SupplierRestrictionLog srl
INNER JOIN MDIDType id on id.IDTypeID = srl.IDTypeID
INNER JOIN MDGovernmentType gt on gt.GovernmentTypeID = srl.MDGovermentTypeID
INNER JOIN MDSupplierRestrictionType srt on srl.MDSupplierRestrictionTypeID = srt.MDSupplierRestrictionTypeID
LEFT JOIN MDSupplierRestrictionStatus srs on srs.MDSupplierRestrictionStatusID = srl.MDSupplierRestrictionStatusID
INNER JOIN MDSupplierRestrictionRejectionReason srrr on srrr.MDSupplierRestrictionRejectionReasonID = srl.MDSupplierRestrictionRejectionReasonID
Where 
	srl.SupplierRestrictionID = @supplierRestrictionId
END
GO

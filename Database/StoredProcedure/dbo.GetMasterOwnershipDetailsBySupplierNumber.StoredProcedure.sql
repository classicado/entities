USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterOwnershipDetailsBySupplierNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		RORY MCCRINDLE
-- Create date: 2015-10-30
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [GetMasterOwnershipDetailsBySupplierNumber] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterOwnershipDetailsBySupplierNumber]
    @MasterSupplierNumber varchar(50)
AS
SET NOCOUNT ON;
	SET Transaction Isolation Level Read Uncommitted;

SELECT 
	mo.MasterOwnershipID,
	dt.Code[DirectorTypeCode],
	dt.Name[DirectorTypeName],
	MC.Code[CountryTypeCode],
	mc.Name[CountryTypeName], 
	MDT.Code[IDTypeCode],
	MDT.Name[IDTypeName],
	MDS.Code[DirectorStatusTypeCode],
	MDS.Name[DirectorStatusTypeName],
	MO.SAIDNumber,
	MO.ForeignIDNUmber,
	MO.ForeignPassportNumber,
	mo.WorkPermitNumber,
	mo.Name,
	mo.Surname,
	mo.AppointmentDate,
	mo.IsActive,
	mo.CreatedDate,
	mo.EditDate,
	mo.LastValidationDate [LastVerificationDate]
	,ISNULL((SELECT DISTINCT FT_TBL.[SuburbName] + ', ' + FT_TBL.[CityName]  FROM vFTSMDLocalityXML AS FT_TBL WHERE [FT_TBL].[SuburbID] = mo.SuburbID), '') AS SuburbName
	,ISNULL(mo.SuburbID, 0) AS SuburbID
	,ISNULL(mo.IsSIImport, 0) AS IsSIImport
	,ISNULL(mo.IsOwner, 0) AS IsOwner
	,ISNULL(mo.CellphoneNumber, '') AS CellphoneNumber
	,ISNULL(mo.Email, '') AS Email
	,ISNULL(mo.GenderID, 0) AS GenderID
	,ISNULL(mo.EthnicGroupID, 0) AS EthnicGroupID
	,ISNULL(mo.OwnershipPercentage, 0.00) AS OwnershipPercentage
	FROM MasterOwnership MO 
	LEFT JOIN MDDirectorType DT ON dt.DirectorTypeID = mo.DirectorTypeID
	LEFT JOIN MDCountry MC ON MC.CountryID = mo.CountryID
	LEFT JOIN MDIDType MDT ON MDT.IDTypeID = MO.IDTypeID
	LEFT JOIN MDDirectorStatus MDS ON MDS.DirectorStatusID = MO.DirectorStatusID
	LEFT JOIN LinkMasterSupplierOwnership LMO ON MO.MasterOwnershipID = LMO.MasterOwnershipID 
	LEFT JOIN MasterSupplierIdentification MSI ON MSI.MasterSupplierIdentificationID = LMO.MasterSupplierID
	WHERE  
		MSI.[SupplierNumber] = @MasterSupplierNumber;


GO

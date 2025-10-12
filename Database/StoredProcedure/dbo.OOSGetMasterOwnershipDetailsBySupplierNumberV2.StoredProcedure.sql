USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[OOSGetMasterOwnershipDetailsBySupplierNumberV2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		JEMAINE SHEZI
-- Create date: 2017-03-31
-- Description:	Get all supplier details by MasterSupplierNumber
-- Example: EXEC [OOSGetMasterOwnershipDetailsBySupplierNumberV2] 'MAAA0000001'
-- =============================================
CREATE PROCEDURE [dbo].[OOSGetMasterOwnershipDetailsBySupplierNumberV2]
    @MasterSupplierNumber VARCHAR(50)
AS
SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT 
	mo.MasterOwnershipID'DirectorID'
	,mo.Name'Name'
	,mo.Surname'Surname'
	,mo.AppointmentDate'AppointmentDate'
	,mo.IsActive'IsActive'
	,MC.Code'CountryTypeCode'
	,MDT.Code'IDTypeCode'
	,MDS.Code'DirectorStatusTypeCode'
	,MO.SAIDNumber'SAIDNumber'
	,MO.ForeignIDNUmber'ForeignIDNUmber'
	,MO.ForeignPassportNumber'ForeignPassportNumber'
	,mo.WorkPermitNumber'WorkPermitNumber'
	,mo.LastValidationDate'LastVerificationDate'
	,ISNULL(mo.IsOwner, 0)'IsOwner'
	,ISNULL(mo.CellphoneNumber, '')'CellphoneNumber'
	,ISNULL(mo.Email, '')'EmailAddress'
	,ISNULL(MDGEN.[Code], '') 'GenderCode'
	,ISNULL(MDGEN.[GenderID], 0) 'GenderID'
	,ISNULL(MDETH.[Code], '') 'EthnicGroupCode'
	,ISNULL(MDETH.[EthnicGroupID], 0) 'EthnicGroupID'
	,ISNULL(mo.OwnershipPercentage, 0.00)'OwnershipPercentage'
	,'FuturePlaceHolder' AS 'Field1'
	,'FuturePlaceHolder' AS 'Field2'
	,'FuturePlaceHolder' AS 'Field3'
	,mo.CreatedDate 'CreatedDate'
	,mo.EditDate 'EditDate'
	,ISNULL(LMS.DemographicsID, 0) 'DemographicsID'
FROM MasterOwnership MO 
	LEFT JOIN MDDirectorType DT WITH(NOLOCK) ON dt.DirectorTypeID = mo.DirectorTypeID
	LEFT JOIN MDCountry MC WITH(NOLOCK) ON MC.CountryID = mo.CountryID
	LEFT JOIN MDIDType MDT WITH(NOLOCK) ON MDT.IDTypeID = MO.IDTypeID
	LEFT JOIN MDDirectorStatus MDS WITH(NOLOCK) ON MDS.DirectorStatusID = MO.DirectorStatusID
	LEFT JOIN LinkMasterSupplierOwnership LMO WITH(NOLOCK) ON MO.MasterOwnershipID = LMO.MasterOwnershipID 
	LEFT JOIN MasterSupplierIdentification MSI WITH(NOLOCK) ON MSI.MasterSupplierIdentificationID = LMO.MasterSupplierID
	LEFT JOIN MDGender MDGEN WITH(NOLOCK) ON MDGEN.GenderID = MO.GenderID
	LEFT JOIN MDEthnicGroup MDETH WITH(NOLOCK) ON MDETH.EthnicGroupID = MO.EthnicGroupID
	LEFT JOIN LinkRequestOwnershipDemographics LMS ON LMS.RequestOwnershipID = MO.MasterOwnershipID
WHERE  
	MSI.[SupplierNumber] = @MasterSupplierNumber;


GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestOwnershipNonNaturalDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestOwnershipNonNaturalDetails]
(
	@RequestOwnershipNonNaturalID Int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    select
		RequestOwnershipNonNaturalID
		,MasterOwnershipNonNaturalID
		,n.LegalName
		,n.TradingName
		,SharesInterestPercentage
		,n.IsActive
		,n.CreatedUserID
		,n.CreatedDate
		,n.EditUserID
		,n.EditDate
		,SupplierNumber
		,s.[Name] AS Supplier
		,c.[Name] AS SpplierSubType
		,i.[Name] AS IdentificationType
		,g.[Name] AS GovernmentType
		,n.SupplierClassificationID
        ,n.SupplierSubClassificationID
        ,n.IDTypeID
        ,n.BusinessStatusID
        ,n.GovernmentTypeID
        ,n.ForeignCompanyRegistrationNumber
        ,n.InternationalSecuritiesIdentificationNumber
		,n.SAIDNumber
        ,n.SATrustRegistrationNumber
        ,n.SACompanyNumber
        ,n.ForeignTrustRegistrationNumber
        ,n.AccountingOfficerInternalIdentificationNumber
		,n.NonProfitOrganisationNumber
		,n.OoSIDNumber
	FROM
		RequestOwnershipNonNatural n
	LEFT JOIN
		MDSupplierClassification s
		ON n.SupplierClassificationID = s.SupplierClassificationID
	LEFT JOIN 
		MDSupplierSubClassification c
		ON n.SupplierSubClassificationID = c.SupplierSubClassificationID
	LEFT JOIN
		MDIDType i
		ON n.IDTypeID = i.IDTypeID
	LEFT JOIN
		MDGovernmentType g
		ON n.GovernmentTypeID = g.GovernmentTypeID
	WHERE
		RequestOwnershipNonNaturalID = @RequestOwnershipNonNaturalID
END
GO

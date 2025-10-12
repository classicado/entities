USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierDirectorOwnersOrders]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierDirectorOwnersOrders]

@SupplierNumber varchar (11)

--@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
DECLARE @SupplierIdentificationID INT
--, @SupplierNumber varchar (11) = 'maaa0000348'
SELECT
@SupplierIdentificationID = [MasterSupplierIdentificationID]
FROM
[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
WHERE
[SupplierNumber] = @SupplierNumber;

	;WITH cte AS (select distinct * from (
	SELECT DISTINCT 
	A.[MasterSupplierIdentificationID] id1, CASE d .Value WHEN 1 THEN 'Yes' WHEN 0 THEN 'No' END [Government_Employee], 
	c.Name + ' ' + c.Surname AS [Employee_Name], c.SAIDNumber AS SAIDnr, c.CellphoneNumber AS [Employee_Cellphone_number], 
	c.Email AS [Employee_email], a.SupplierNumber MNr, mged.Department DEPT, g.GovernmentTypeID GID, t .name AS OOS, 
	mc.Name + ' ' + mc.Surname AS [Contact_Name], mc.CellphoneNumber Contact_Cell, mc.EmailAddress Contact_Email
	FROM            [dbo].[MasterSupplierFlag] D INNER JOIN
	[dbo].[MDSupplierFlag] F ON F.[SupplierFlagID] = D .[SupplierFlagTypeID] AND D.[SupplierFlagTypeID] = 1 /* Gov Employee*/ AND 
	D .[SubsetID] = 6 /* Members/Directors*/ AND d .Value = 1 AND F.[Name] = 'DPSA' INNER JOIN
	MasterGovEmployeeDepartment mged ON mged.MasterSupplierFlagID = D .MasterSupplierFlagID INNER JOIN
	[dbo].[MasterSupplierIdentification] A ON A.MasterSupplierIdentificationID = d .mastersubsetid AND A.[IsActive] = 1 INNER JOIN
	[dbo].[MasterSupplierDetail] G ON G.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] INNER JOIN
	linkorganofstateuser lur ON lur.OrganOfStateID = g.GovernmentTypeID INNER JOIN
	MDGovernmentType t ON t .GovernmentTypeID = g.GovernmentTypeID INNER JOIN
	[dbo].[LinkMasterSupplierOwnership] B ON B.MasterSupplierID = a.MasterSupplierIdentificationID INNER JOIN
	[dbo].[MasterOwnership] C ON C.[MasterOwnershipID] = B.[MasterOwnershipID] AND C.IDTypeID = 1 /* SA ID Number*/ AND 
	C.IsActive = 1 INNER JOIN
	[dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = C.[DirectorStatusID] AND E.[Name] <> 'Removed' INNER JOIN
	LinkMastersupplierContact lmsc ON lmsc.MasterSupplierID = a.MasterSupplierIdentificationID INNER JOIN
	MasterContact mc ON mc.MasterContactID = lmsc.MasterContactID AND 
	IsPreferred = 1 AND A.[MasterSupplierIdentificationID] = @SupplierIdentificationID

	
	
	UNION
	SELECT DISTINCT 
	A.[MasterSupplierIdentificationID] id1, CASE d .Value WHEN 1 THEN 'Yes' WHEN 0 THEN 'No' END [Government_Employee], 
	c.Name + ' ' + c.Surname AS [Employee_Name], c.SAIDNumber AS SAIDnr, c.CellphoneNumber AS [Employee_Cellphone_number], 
	c.Email AS [Employee_email], a.SupplierNumber MNr, mged.Department DEPT, g.GovernmentTypeID GID, t .name AS OOS, 
	mc.Name + ' ' + mc.Surname AS [Contact_Name], mc.CellphoneNumber Contact_Cell, mc.EmailAddress Contact_Email
	FROM            [dbo].[MasterSupplierIdentification] A INNER JOIN
	[dbo].[MasterSupplierDetail] G ON G.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] INNER JOIN
	MDGovernmentType t ON t .GovernmentTypeID = g.GovernmentTypeID INNER JOIN
	[dbo].[LinkMasterSupplierOwnership] B ON B.[MasterSupplierID] = A.[MasterSupplierIdentificationID] INNER JOIN
	[dbo].[MasterOwnership] C ON C.[MasterOwnershipID] = B.[MasterOwnershipID] AND C.IDTypeID = 1 /* SA ID Number*/ AND 
	C.IsActive = 1 INNER JOIN
	[dbo].[MDDirectorStatus] E ON E.[DirectorStatusID] = C.[DirectorStatusID] AND E.[Name] <> 'Removed' INNER JOIN
	[dbo].[MasterSupplierFlag] D ON D .[MasterSubsetID] = C.[MasterOwnershipID] AND D .[SupplierFlagTypeID] = 1 /* Gov Employee*/ AND 
	D .[SubsetID] = 6 /* Members/Directors*/ INNER JOIN
	[dbo].[MDSupplierFlag] F ON F.[SupplierFlagID] = D .[SupplierFlagTypeID] AND F.[Name] = 'DPSA' INNER JOIN
	MasterGovEmployeeDepartment mged ON mged.MasterSupplierFlagID = D .MasterSupplierFlagID INNER JOIN
	LinkMastersupplierContact lmsc ON lmsc.MasterSupplierID = a.MasterSupplierIdentificationID INNER JOIN
	MasterContact mc ON mc.MasterContactID = lmsc.MasterContactID AND 
	IsPreferred = 1 AND A.[MasterSupplierIdentificationID] = @SupplierIdentificationID
	/*LEFT JOIN  [dbo].[GovernmentEmployee] GE ON GE.IdentificationNumber = C.SAIDNumber*/ WHERE A.[IsActive] = 1 AND d .Value = 1 
	) a


	 OUTER 
	apply
	(SELECT DISTINCT * from ( select distinct
	vd.SupplierNumber[CSD_Supplier_number], vd.LegalName AS [Supplier_name], FORMAT(vd.CreatedDate, 'yyyyMMdd') 
	AS [Supplier_registration_date], CASE WHEN vd.IsActive = 1 THEN 'Active' ELSE 'Inactive' END [Supplier_status], FORMAT(vd.EditDate, 
	'yyyyMMdd') AS [Supplier_status_date], vd.SupplierInactiveReason[Status_reason], vd.Name + ' ' + vd.Surname AS [Director_Name], 
	vd.SAIDNumber[Director_SAIDnumber], o.OrderDate, sum(o.TotalOrderAmount) OVER (Partition BY vd.SupplierNumber
	ORDER BY O.OrderNumber DESC) AS [Total_Order_Amount], O.OrderNumber AS [Order_Number], 
	CASE WHEN vd.[DirectorIsActive] = 1 THEN 'Active' ELSE 'Inactive' END [Director_status], FORMAT(vd.[DirectorEditDate], 'yyyyMMdd') 
	AS [Director_status_date], g.Name[Department_OrderName], CASE WHEN vd.[SupplierClassificationID] = 5 OR
	vd.[SupplierClassificationID] = 6 OR
	vd.[SupplierSubClassificationID] = 15 THEN 'Is OoS Type' ELSE 'Is NOT OoS Type' END [OoS_Type]
	,o.MasterSupplierIdentificationID 
	FROM            vSupplierDirectorFlag vd LEFT JOIN
	MasterSupplierOrders o ON o.SupplierNumber = vd.SupplierNumber LEFT JOIN
	MDGovernmentType g ON g.GovernmentTypeID = o.GovernmentTypeID INNER JOIN
	mastersupplierdetail msd ON msd.SAIDNumber = vd.SAIDNumber) x
	       
	) b WHERE B.Director_SAIDnumber = A.SAIDnr
	
	
	)
	SELECT DISTINCT *
	FROM            cte C 
	--WHERE C.MNr in (@SupplierNumber)
	
	outer apply(

	SELECT DISTINCT *
	FROM            (SELECT DISTINCT 
	msd.LegalName AS [CSD Supplier legal name], msd.TradingName AS [CSD Supplier Trading as name], 
	msi.MasterSupplierIdentificationID id3
	FROM            MasterSupplierIdentification msi LEFT JOIN
	MasterSupplierDetail msd ON 
	msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID /*AND msd.SupplierClassificationID not in (5,6) and msd.SupplierSubClassificationID in (1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25,26,27,28,62) */ INNER
	JOIN
	LinkMasterSupplierOwnership lmso ON lmso.MasterSupplierID = msi.MasterSupplierIdentificationID LEFT JOIN
	MasterOwnershipDirectorType MODT ON MODT.MasterOwnershipID = lmso.MasterOwnershipID LEFT JOIN
	MasterOwnership MO ON MO.MasterOwnershipID = MODT.MasterOwnershipID LEFT JOIN
	MDGovernmentType T ON T .GovernmentTypeID = MSD.GovernmentTypeID LEFT JOIN
	MDSupplierClassification c ON c.SupplierClassificationID = msd.SupplierClassificationID LEFT JOIN
	MDSupplierSubClassification cc ON cc.SupplierSubClassificationID = msd.SupplierSubClassificationID AND 
	cc.SupplierSubClassificationID = c.SupplierClassificationID
	GROUP BY mo.name, mo.surname, MO.idtypeid, msi.SupplierNumber, MO.IsActive, msd.CreatedDate, msd.EditDate, mo.[MasterOwnershipID], 
	MO.SAIDNumber, MO.SAIDNumber, MO.ForeignIDNumber, MO.ForeignPassportNumber, MSD.SACompanyNumber, 
	MSD.ForeignCompanyRegistrationNumber, MSD.InternationalSecuritiesIdentificationNumber, MSD.SATrustRegistrationNumber, 
	MSD.ForeignTrustRegistrationNumber, MSD.WorkPermitNumber, MSD.NonProfitOrganisationNumber, MO.OwnershipPercentage, 
	T .NAME, MSI.MasterSupplierIdentificationID, c.Name, cc.name, msd.LegalName, msd.TradingName) 
	Dir where dir.id3 = @SupplierIdentificationID  ) d 

	

		
	OUTER apply
	(
	select distinct * from
	(SELECT DISTINCT 
	lmi.MasterSupplierIdentificationID linkMasterID, FORMAT(vd.CreatedDate, 'yyyyMMdd') AS [Supplierregistration_date], 
	CASE WHEN vd.IsActive = 1 THEN 'Active' ELSE 'Inactive' END [Supplierstatus], FORMAT(vd.EditDate, 'yyyyMMdd') 
	AS [Supplierstatus_date], vd.SAIDNumber[DirectorSAID_number], 
	CASE WHEN vd.[DirectorIsActive] = 1 THEN 'Active' ELSE 'Inactive' END [Directorstatus], FORMAT(vd.[DirectorEditDate], 'yyyyMMdd') 
	AS [Directorstatus_date]
	FROM            vSupplierDirectorFlag vd LEFT JOIN
	MasterSupplierOrders o ON o.SupplierNumber = vd.SupplierNumber LEFT JOIN
	MDGovernmentType g ON g.GovernmentTypeID = o.GovernmentTypeID LEFT JOIN
	LinkMasterSupplierIdentification lmi ON lmi.MasterSupplierIdentificationID = o.MasterSupplierIdentificationID
	and o.MasterSupplierIdentificationID in (@SupplierIdentificationID)) status
		) E
     

		
	OUTER apply
	            (SELECT DISTINCT 
	/*top 100*/ msi.MasterSupplierIdentificationID, msi.SupplierNumber, c.Name SupplierType, sc.Name SupplierSubType, ISNULL(t .Name, 
	'') AS EnterpriseType, ISNULL(cc.Name, '') AS StatusLevel, 
	msi.IsActive
	,msd.SAIDNumber
	/*,ISNULL(b.SupplierRestricted, '' ) AS SupplierRestricted*/ FROM MasterSupplierIdentification msi INNER JOIN
	MasterSupplierDetail msd ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID INNER JOIN
	MDSupplierClassification c ON c.SupplierClassificationID = msd.SupplierClassificationID INNER JOIN
	MDSupplierSubClassification sc ON sc.SupplierSubClassificationID = msd.SupplierSubClassificationID LEFT JOIN
	MDBBBEETotalAnnualTurnover t ON t .TotalAnnualTurnoverID = msd.TotalAnnualTurnoverID LEFT JOIN
	LinkMasterSupplierBBBEEDetails dd ON dd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID LEFT JOIN
	MasterBBBEEDetails d ON d .MasterBBBEEDetailsID = dd.MasterBBBEEDetailsID LEFT JOIN
	MDBBBEEStatusLevelOfContributor cc ON cc.BBBEEStatusLevelOfContributorID = d .BBBEEStatusLevelOfContributorID
	where msi.MasterSupplierIdentificationID = @SupplierIdentificationID
	--and msd.SAIDNumber = e.DirectorSAID_number
	)  f


OUTER 

	apply
	(
	 select distinct top 1 *from (
	(SELECT DISTINCT TOP 1 CASE msf.SupplierFlagTypeID WHEN 1 THEN 'yes' ELSE 'No' END OwnerGovEmp
	FROM            LinkMasterSupplierOwnership lo1 INNER JOIN
	MasterOwnership mo1 ON mo1.MasterOwnershipID = lo1.MasterOwnershipID INNER JOIN
	MasterSupplierFlag msf ON msf.MasterSubsetID = mo1.MasterOwnershipID LEFT JOIN
	MDDirectorStatus mds ON mds.DirectorStatusID = mo1.DirectorStatusID LEFT JOIN
	MDSupplierFlag mdsf ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID
	WHERE        lo1.MasterSupplierID = f.MasterSupplierIdentificationID AND msf.SubsetID = 6 AND msf.SupplierFlagTypeID = 1 AND 
	mds.Name <> 'Removed' AND msf.IsActive = 1 AND msf.Value = 1/*and mo.IDTypeID=1*/ )
	
	 OwnerVEMPFLAG 
	
	OUTER apply
	(SELECT DISTINCT 
	TOP 1 CASE WHEN msd.editdate >= m.PeriodFrom AND 
	m.EffectiveDate <= m.PeriodTo THEN 'Yes' ELSE 'No' END OwnerRestricted
	FROM            LinkMasterSupplierOwnership lo1 INNER JOIN
	mastersupplierdetail msd ON msd.MasterSupplierIdentificationID = lo1.MasterSupplierID INNER JOIN
	MasterOwnership mo1 ON mo1.MasterOwnershipID = lo1.MasterOwnershipID LEFT JOIN
	MDRestrictedSuppliers m ON 
	m.IdentificationNumber = (CASE WHEN MSD.idtypeid = 1 THEN mo1.SAIDNumber WHEN MSD.idtypeid = 2 THEN mo1.ForeignIDNumber
	WHEN MSD.idtypeid = 3 THEN mo1.ForeignPassportNumber WHEN MSD.idtypeid = 4 THEN msd.SACompanyNumber WHEN MSD.idtypeid
	= 5 THEN msd.ForeignCompanyRegistrationNumber WHEN MSD.idtypeid = 6 THEN msd.InternationalSecuritiesIdentificationNumber WHEN
	MSD.idtypeid = 7 THEN msd.SATrustRegistrationNumber WHEN MSD.idtypeid = 8 THEN msd.ForeignTrustRegistrationNumber WHEN
	MSD.idtypeid = 9 THEN mo1.WorkPermitNumber WHEN MSD.idtypeid = 11 THEN msd.NonProfitOrganisationNumber ELSE 'Unspecified'
	END) INNER JOIN
	MasterSupplierFlag msf ON msf.MasterSubsetID = mo1.MasterOwnershipID LEFT JOIN
	MDDirectorStatus mds ON mds.DirectorStatusID = mo1.DirectorStatusID LEFT JOIN
	MDSupplierFlag mdsf ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID
	WHERE        msf.SubsetID = 6 AND msf.SupplierFlagTypeID = 2 AND mds.Name <> 'Removed' AND msf.Value = 1 AND msf.IsActive = 1/* = 'Yes'*/ )
	
	OwnerRestricted 
	
	OUTER apply
	(SELECT DISTINCT TOP 1 CASE msf.SupplierFlagTypeID WHEN 1 THEN 'yes' ELSE 'No' END SupplierGovEmp
	FROM            MasterSupplierFlag msf LEFT JOIN
	MDSupplierFlag mdsf ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID
	WHERE        msf.MasterSubsetID = f.MasterSupplierIdentificationID AND msf.SubsetID = 1 AND msf.SupplierFlagTypeID = 1 AND 
	msf.IsActive = 1 AND msf.Value = 1/*and mo.IDTypeID=1*/ ) SIVEMPFLAG 
	
	OUTER apply
	(SELECT DISTINCT 
	TOP 1 CASE WHEN msd.editdate >= m.PeriodFrom AND 
	m.EffectiveDate <= m.PeriodTo THEN 'Yes' ELSE 'No' END SupplierRestricted
	FROM            MasterSupplierFlag msf LEFT JOIN
	MDSupplierFlag mdsf ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID INNER JOIN
	LinkMasterSupplierSupplierFlag ff ON ff.MasterSupplierFlagID = msf.MasterSupplierFlagID INNER JOIN
	mastersupplierdetail msd ON msd.MasterSupplierIdentificationID = ff.MasterSupplierIdentificationID LEFT JOIN
	MDRestrictedSuppliers m ON 
	m.IdentificationNumber = (CASE WHEN MSD.idtypeid = 1 THEN MSD.SAIDNumber WHEN MSD.idtypeid = 2 THEN MSD.ForeignIDNumber
	WHEN MSD.idtypeid = 3 THEN MSD.ForeignPassportNumber WHEN MSD.idtypeid = 4 THEN msd.SACompanyNumber WHEN MSD.idtypeid
	= 5 THEN msd.ForeignCompanyRegistrationNumber WHEN MSD.idtypeid = 6 THEN msd.InternationalSecuritiesIdentificationNumber WHEN
	MSD.idtypeid = 7 THEN msd.SATrustRegistrationNumber WHEN MSD.idtypeid = 8 THEN msd.ForeignTrustRegistrationNumber WHEN
	MSD.idtypeid = 9 THEN MSD.WorkPermitNumber WHEN MSD.idtypeid = 11 THEN msd.NonProfitOrganisationNumber ELSE 'Unspecified'
	END)
	WHERE        msf.SubsetID = 1 AND msf.SupplierFlagTypeID = 2 /* = 'Yes' */ AND msf.Value = 1 AND msf.IsActive = 1) SIRestricted )
)x

END

GO

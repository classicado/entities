USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSuppliersXMLFlag]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ======================================================
-- Author:		Thuli Chamane
-- Create date: 2016-02-29
-- Description:	
-- Usage:		EXEC  [dbo].[GetMasterSuppliersXMLFlag]
-- =======================================================
CREATE PROCEDURE [dbo].[GetMasterSuppliersXMLFlag]
	--@MasterSupplierFlagID INT
AS
BEGIN

DECLARE @Duplicated Table (MasterSupplierFlagID int ,SubsetID int ,SupplierFlagTypeID int ,MasterSubsetID int , Department varchar (800)null)
DECLARE @DuplicatedFinal Table (MasterSupplierFlagID int ,SubsetID int ,SupplierFlagTypeID int ,MasterSubsetID int , Department varchar (800)null)
	
	INSERT INTO @Duplicated  (MasterSupplierFlagID  ,SubsetID  ,SupplierFlagTypeID  ,MasterSubsetID  , Department )
	          Select distinct msf.MasterSupplierFlagID, msf.SubsetID,msf.SupplierFlagTypeID,msf.MasterSubsetID,
					(
						Select  ST1.Department + '; ' AS [text()]
						From MasterGovEmployeeDepartment ST1
						Where ST1.MasterSupplierFlagID = ST2.MasterSupplierFlagID
						ORDER BY ST1.MasterSupplierFlagID
						For XML PATH ('')
					) Department
				From MasterSupplierFlag msf 
				Left jOIN MasterGovEmployeeDepartment ST2
				ON  msf.MasterSupplierFlagID = ST2.MasterSupplierFlagID
				AND msf.SubsetID = 1
				inner join LinkMasterSupplierSupplierFlag lmssf ON lmssf.MasterSupplierFlagID = msf.MasterSupplierFlagID
				inner join MasterSupplierIdentification msi ON msi.MasterSupplierIdentificationID = lmssf.MasterSupplierIdentificationID
				AND msi.MasterSupplierIdentificationID = msf.MasterSubsetID
				UNION
				Select distinct msf.MasterSupplierFlagID, 6 AS SubsetID,msf.SupplierFlagTypeID,msf.MasterSubsetID,
					(
						Select  ST1.Department + '; ' AS [text()]
						From MasterGovEmployeeDepartment ST1
						Where ST1.MasterSupplierFlagID = ST2.MasterSupplierFlagID
						ORDER BY ST1.MasterSupplierFlagID
						For XML PATH ('')
					) Department
				From MasterSupplierFlag MSF 
				left jOIN MasterGovEmployeeDepartment ST2
				ON  msf.MasterSupplierFlagID = ST2.MasterSupplierFlagID
				AND msf.SubsetID = 6
				Inner join MasterOwnership mo
				on msf.MasterSubsetID = mo.MasterOwnershipID

				UNION
				select distinct msf.MasterSupplierFlagID, msf.SubsetID,msf.SupplierFlagTypeID,msf.MasterSubsetID,mdrs.Reason AS Department
				from MasterSupplierFlag msf
				inner join  MDSubset  mdssf
				on msf.SubsetID = mdssf.SubsetID
				AND msf.SubsetID = 1
				AND msf.SupplierFlagTypeID = 2
				inner join LinkMasterSupplierSupplierFlag lmssf on lmssf.MasterSupplierFlagID = msf.MasterSupplierFlagID
				Inner join MasterSupplierDetail msd ON msd.MasterSupplierIdentificationID = lmssf.MasterSupplierIdentificationID
				Left join MDRestrictedSuppliers mdrs ON  (mdrs.IdentificationNumber = msd.SACompanyNumber or mdrs.IdentificationNumber = msd.SAIDNumber)
				
				UNION
				select distinct msf.MasterSupplierFlagID, msf.SubsetID,msf.SupplierFlagTypeID,msf.MasterSubsetID,mdrs.Reason AS Department
				from MasterSupplierFlag msf
				inner join  MDSubset  mdssf
				on msf.SubsetID = mdssf.SubsetID
				AND msf.SubsetID = 6
				AND msf.SupplierFlagTypeID = 2
				inner join LinkMasterSupplierSupplierFlag lmssf on lmssf.MasterSupplierFlagID = msf.MasterSupplierFlagID
				Inner join MasterSupplierDetail msd ON msd.MasterSupplierIdentificationID = lmssf.MasterSupplierIdentificationID
				Left join MDRestrictedSuppliers mdrs ON  (mdrs.IdentificationNumber = msd.SACompanyNumber or mdrs.IdentificationNumber = msd.SAIDNumber)
				ORDER BY  msf.SupplierFlagTypeID

				INSERT INTO @DuplicatedFinal  (MasterSupplierFlagID  ,SubsetID  ,SupplierFlagTypeID  ,MasterSubsetID  , Department )
								select distinct MasterSupplierFlagID,SubsetID,SupplierFlagTypeID,MasterSubsetID, 'Null' 
								from @Duplicated 

								UPDATE a SET a.Department = b.Department 
								from @DuplicatedFinal a inner join @Duplicated b 
								on a.MasterSupplierFlagID= b.MasterSupplierFlagID 
								and a.SubsetID = b.SubsetID 
								and b.Department IS not NULL

								select MasterSupplierFlagID,SubsetID,SupplierFlagTypeID,MasterSubsetID,Case when Department = 'Null' then Null else Department end as Department
								 from @DuplicatedFinal
								 order by SubsetID,MasterSupplierFlagID
END

GO

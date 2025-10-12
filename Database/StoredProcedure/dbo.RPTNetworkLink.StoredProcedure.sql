USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTNetworkLink]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,> exec [dbo].RPTNetworkLink '6505200833087'
-- =============================================
CREATE PROCEDURE [dbo].[RPTNetworkLink]
	
	@Input varchar(50)

AS
	BEGIN

		 		SET transaction isolation level read uncommitted;

DECLARE @NETWORK TABLE (
MasterSupplierIdentificationID INT NOT NULL,
SupplierRegistrationSecurityNumber  VARCHAR(50),
SupplierNumber	VARCHAR(11) NOT NULL,
IsAssociated	INT NOT NULL,
IsActive	    INT NOT NULL,	
SupplierStateID	 INT NOT NULL,
MasterSupplierDetailID INT NOT NULL,
SupplierClassificationID INT NOT NULL,
SupplierSubClassificationID	 INT NOT NULL,
GovernmentTypeID INT NOT NULL,	
IDTypeID INT NOT NULL,
CountryOfOriginID	INT NOT NULL,
LegalName  VARCHAR(500) NULL,
TradingName	VARCHAR(500) NULL,
SAIDNumber	 VARCHAR(50) NULL,
ForeignIDNumber		 VARCHAR(50) NULL,
ForeignPassportNumber	 VARCHAR(50) NULL,	
WorkPermitNumber		 VARCHAR(50) NULL,
SACompanyNumber		 VARCHAR(50) NULL,
ForeignCompanyRegistrationNumber		 VARCHAR(50) NULL,
InternationalSecuritiesIdentificationNumber		 VARCHAR(50) NULL,
SATrustRegistrationNumber		 VARCHAR(50) NULL,
ForeignTrustRegistrationNumber		 VARCHAR(50) NULL,
AccountingOfficerInternalIdentificationNumber		 VARCHAR(50) NULL,	
NonProfitOrganisationNumber		 VARCHAR(50) NULL,
MasterOwnershipID	INT NOT NULL,
IsRegistered	INT  NULL,
CountryID	INT NOT NULL,
OwnershipIDTypeID	INT NOT NULL,
DirectorStatusID	INT NOT NULL,
OwnershipSAIDNumber			 VARCHAR(50) NULL,	
OwnershipForeignIDNUmber       VARCHAR(50) NULL,	
OwnershipForeignPassportNumber  VARCHAR(50) NULL,	
OwnershipWorkPermitNumber       VARCHAR(50) NULL,	
Name							VARCHAR(500) NULL,
Surname				VARCHAR(500) NULL,
DirectorType        VARCHAR(500) NULL,
GovermentEmployee INT  NULL,
GovermentEmployeeDepartment VARCHAR(500)
 )


        DECLARE		@SAIDNumber							varchar(50) = @Input
		DECLARE		@ForeignIDNumber					varchar(50) = @Input	
		DECLARE		@ForeignPassportNumber				varchar(50) = @Input 	
		DECLARE		@WorkPermitNumber					varchar(50) = @Input 
		DECLARE		@SACompanyNumber					varchar(50) = @Input	
		DECLARE		@ForeignCompanyRegistrationNumber	varchar(50) = @Input 	
	    DECLARE		@SATrustRegistrationNumber			varchar(50) = @Input 	
		DECLARE		@ForeignTrustRegistrationNumber		varchar(50) = @Input 	
		DECLARE		@NonProfitOrganisationNumber		varchar(50) = @Input	
		declare     @Totalcount							varchar(50) = @Input


insert into @NETWORK (MasterSupplierIdentificationID,
SupplierRegistrationSecurityNumber,
SupplierNumber,	
IsAssociated,	
ISACTIVE,	
SupplierStateID,	
MasterSupplierDetailID,
SupplierClassificationID,
SupplierSubClassificationID	,
GovernmentTypeID,
IDTypeID,
CountryOfOriginID,	
LegalName,
TradingName,	
SAIDNumber,	
ForeignIDNumber,
ForeignPassportNumber,	
WorkPermitNumber,	
SACompanyNumber,	
ForeignCompanyRegistrationNumber,	
InternationalSecuritiesIdentificationNumber,
SATrustRegistrationNumber,	
ForeignTrustRegistrationNumber,	
AccountingOfficerInternalIdentificationNumber,			
NonProfitOrganisationNumber,	
MasterOwnershipID,
IsRegistered,	
CountryID,	
OwnershipIDTypeID,	
DirectorStatusID,		
OwnershipSAIDNumber,	
OwnershipForeignIDNUmber,	
OwnershipForeignPassportNumber,	
OwnershipWorkPermitNumber,	
Name,	
Surname,
DirectorType
)

SELECT distinct msi.MasterSupplierIdentificationID,
msi.SupplierRegistrationSecurityNumber,
msi.SupplierNumber,
msi.IsAssociated,
CASE WHEN msi.IsActive = 0 THEN 1 WHEN msi.IsActive = 1 THEN 10 END AS ISACTIVE,	
msi.SupplierStateID,	
msd.MasterSupplierDetailID,
msd.SupplierClassificationID,
msd.SupplierSubClassificationID,
msd.GovernmentTypeID,	
msd.IDTypeID,
msd.CountryOfOriginID,	
msd.LegalName,
msd.TradingName,	
msd.SAIDNumber,	
msd.ForeignIDNumber,	
msd.ForeignPassportNumber,	
msd.WorkPermitNumber,	
msd.SACompanyNumber,	
msd.ForeignCompanyRegistrationNumber,	
msd.InternationalSecuritiesIdentificationNumber,	
msd.SATrustRegistrationNumber,	
msd.ForeignTrustRegistrationNumber,	
msd.AccountingOfficerInternalIdentificationNumber,	
msd.NonProfitOrganisationNumber,	
mo.MasterOwnershipID,	
mo.IsRegistered,	
mo.CountryID,	
mo.IDTypeID as OwnershipIDTypeID,	
mo.DirectorStatusID,		
mo.SAIDNumber as OwnershipSAIDNumber,	
mo.ForeignIDNUmber as OwnershipForeignIDNUmber,	
mo.ForeignPassportNumber as OwnershipForeignPassportNumber,	
mo.WorkPermitNumber as OwnershipWorkPermitNumber,	
mo.Name,	
mo.Surname,
(SELECT STUFF((SELECT 
				',' + Y.[Name]
				FROM [dbo].[MasterOwnershipDirectorType] Z
				INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
				WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
				GROUP BY Y.[Name]
				ORDER BY Y.[Name]
				FOR XML PATH('')), 1, 1, '')) AS [DirectorType]
from MasterSupplierIdentification msi
inner join MasterSupplierDetail msd on msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID
inner join LinkMasterSupplierOwnership lmso on lmso.MasterSupplierID = msi.MasterSupplierIdentificationID
INNER JOIN MasterOwnership mo ON mo.MasterOwnershipID = lmso.MasterOwnershipID
and (msd.ForeignIDNumber = @ForeignPassportNumber
	or mo.ForeignIDNUmber = @ForeignPassportNumber
	or msd.SAIDNumber = @SAIDNumber
	or mo.SAIDNumber = @SAIDNumber
	or msd.ForeignPassportNumber = @ForeignPassportNumber
	or mo.ForeignPassportNumber = @ForeignPassportNumber
	or msd.SACompanyNumber = @SACompanyNumber
	or msd.ForeignCompanyRegistrationNumber = @ForeignCompanyRegistrationNumber
	or msd.SATrustRegistrationNumber = @SATrustRegistrationNumber
	or msd.NonProfitOrganisationNumber = @NonProfitOrganisationNumber
	or msd.ForeignTrustRegistrationNumber = @ForeignTrustRegistrationNumber
	or msd.WorkPermitNumber = @WorkPermitNumber
	or mo.WorkPermitNumber = @WorkPermitNumber)

set @Totalcount = (select count(*) from @NETWORK)
	update @NETWORK set GovermentEmployee = 10 , GovermentEmployeeDepartment = 'Not a government employee'

	Select distinct msf.MasterSupplierFlagID, msf.SubsetID,msf.SupplierFlagTypeID,msf.MasterSubsetID,
					(
						Select  ST1.Department + '; ' AS [text()]
						From MasterGovEmployeeDepartment ST1
						Where ST1.MasterSupplierFlagID = ST2.MasterSupplierFlagID
						ORDER BY ST1.MasterSupplierFlagID
						For XML PATH ('')
					) Department
					into #test
				From MasterSupplierFlag MSF 
				left jOIN MasterGovEmployeeDepartment ST2
				ON  msf.MasterSupplierFlagID = ST2.MasterSupplierFlagID
				AND msf.SubsetID = 6
				Inner join MasterOwnership mop
				on msf.MasterSubsetID = mop.MasterOwnershipID
				and msf.SupplierFlagTypeID = 1
				and Department is not null
				inner join @Network z on mop.MasterOwnershipID = z.MasterOwnershipID
				and (mop.SAIDNumber = @SAIDNumber
				or mop.ForeignIDNUmber = @ForeignIDNumber
				or mop.ForeignPassportNumber = @ForeignPassportNumber
				or mop.WorkPermitNumber = @WorkPermitNumber)


Update a
set a.GovermentEmployeeDepartment = b.Department,
    a.GovermentEmployee = 1
from @NETWORK a
inner join #test b on a.MasterOwnershipID = b.MasterSubsetID and b.Department <> 'Not a government employee'


	SELECT		 SupplierNumber,LegalName,TradingName,
			CASE WHEN OwnershipIDTypeID = 1 THEN OwnershipSAIDNumber
				 WHEN OwnershipIDTypeID = 2 THEN OwnershipForeignIDNUmber
				 WHEN OwnershipIDTypeID = 3 THEN OwnershipForeignPassportNumber
				 WHEN OwnershipIDTypeID = 4 THEN OwnershipSAIDNumber
				 END AS OwnershipIdentification,
			CASE WHEN IDTypeID = 1 THEN SAIDNumber
				 WHEN IDTypeID = 2 THEN ForeignIDNumber
				 WHEN IDTypeID = 3 THEN ForeignPassportNumber
				 WHEN IDTypeID = 4 THEN SACompanyNumber
				 WHEN IDTypeID = 5 THEN ForeignCompanyRegistrationNumber
				 WHEN IDTypeID = 6 THEN InternationalSecuritiesIdentificationNumber
				 WHEN IDTypeID = 7 THEN SATrustRegistrationNumber
				 WHEN IDTypeID = 8 THEN ForeignTrustRegistrationNumber
				 WHEN IDTypeID = 9 THEN WorkPermitNumber
				 WHEN IDTypeID = 11 THEN NonProfitOrganisationNumber
				 END AS SIIdentificationNumber,
				 DirectorType,
				 IsActive,
				 GovermentEmployee,
				 name +' ' +surname as DirectorOrMember,
				 @Totalcount as Totalcount,
				 SupplierRegistrationSecurityNumber,
				 GovermentEmployeeDepartment
	FROM	     @NETWORK



    END

GO

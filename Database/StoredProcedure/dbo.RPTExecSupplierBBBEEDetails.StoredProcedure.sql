USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTExecSupplierBBBEEDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ===================================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
-- EXEC [RPTExecSupplierBBBEEDetails] 'MAAA0000069','AA77FB92-0309-400D-9057-73CAD9C3732E'
-- ===================================================================================

CREATE   PROCEDURE [dbo].[RPTExecSupplierBBBEEDetails]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;


SELECT TOP 1 mbed.[MasterBBBEEDetailsID]
             ,mbed.[CertificateIssueDate]   AS [CertificateIssueDate]
			 ,mbed.CertificateSignDate   AS CertificateSignDate
             ,mbed.[CertificateIssueExpiryDate]   AS [CertificateIssueExpiryDate]
			 ,mbed.SwornAffidavitExpiryDate  AS SwornAffidavitExpiryDate
			 ,mbed.CertificateSignByName
			 ,mdsva.Name as SANASAccreditedAgency
             ,mdbesloc.name  AS [BBBEEStatusLevelOfContributor] 		 
	 		 
	        ,Case  mbed.[CertificateTypeID] when  3 THEN 'B-BBEE Certificate From CIPC' when 1 then 'B-BBEE Certificate' when 4 then 'None' when 2 then 'Sworn Affidavit'   END AS    [CertificateType]
	  	    , case  
	  	    	when isnull(ss.BBBEEStatusID, 0) = 0    
	  	    		then (CASE WHEN cast(mbed.CertificateIssueExpiryDate as date) >= GETDATE() AND mbed.CertificateTypeID = 3 THEN 'Active' ELSE replace(ss.name, 'Invalid', '')  END )  
	  	    	ELSE   replace(ss.name, 'Invalid', '')
	  	      end as Status
		   , mbed.CertificateTypeID		
		   ,Case  mbed.[CertificateTypeID] when  3 THEN 'Verified with CIPC' else 'Manual verification required' end as  [Verification Status]
		   , mdvebr.Name as VerificationRegulator			  
		 	, Case when mdvebr.BBBEEVerificationRegulatorID = 1 THEN MBED.AccountingOfficer
					WHEN mdvebr.BBBEEVerificationRegulatorID = 4 THEN ir.AuditorName
					WHEN mdvebr.BBBEEVerificationRegulatorID = 6 THEN MBED.AccountingOfficer
					WHEN mdvebr.BBBEEVerificationRegulatorID = 5 THEN 	mdsva.Name
					END AS ACCREDITTYPE		

FROM [dbo].[MasterBBBEEDetails] mbed
LEFT JOIN LinkMasterSupplierBBBEEDetails lmbed WITH (NOLOCK)  ON mbed.MasterBBBEEDetailsID = lmbed.MasterBBBEEDetailsID
inner JOIN (SELECT
                        [MasterSupplierIdentificationID]
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        MasterSupplierIdentificationID = @SupplierIdentificationID
                 --      AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmbed.[MasterSupplierIdentificationID]
LEFT JOIN  [dbo].[ContactDetails] cdc WITH (NOLOCK) ON   cdc.UserID = mbed.CreatedUserID
LEFT JOIN  [dbo].[ContactDetails] cde WITH (NOLOCK) ON   cde.UserID = mbed.EditUserID
LEFT JOIN MDBBBEEVerificationRegulator mdvebr  WITH (NOLOCK)
	ON mdvebr.BBBEEVerificationRegulatorID = mbed.BBBEEVerificationRegulatorID
LEFT JOIN MDBBBEEStatusLevelOfContributor mdbesloc ON mdbesloc.BBBEEStatusLevelOfContributorID = mbed.BBBEEStatusLevelOfContributorID
	LEFT JOIN MDBBBEESANASVerificationAgencies mdsva  WITH (NOLOCK)
	ON mdsva.SanasVerificationAgencyID = mbed.SANASAccreditedAgencyID
	left join MDBBBEECertificateType t on t.CertificateTypeID = mbed.CertificateTypeID
	LEFT join MDBBBEEStatusLevelOfContributor c on c.BBBEEStatusLevelOfContributorID = mbed.BBBEEStatusLevelOfContributorID 
	left join MDBBBEEIRBARegisteredAuditors ir on ir.IRBARegisteredAuditorID = mbed.IRBARegisteredAuditorID
	left join MDBBBEEStatus ss on ss.BBBEEStatusID = mbed.BBBEEStatusID
ORDER BY mbed.EditDate desc;
end
GO

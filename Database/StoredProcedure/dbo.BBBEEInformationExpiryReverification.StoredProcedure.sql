USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[BBBEEInformationExpiryReverification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =================================================================================================== 
-- Author:		Adolf Mapadimeng
-- Create date: 18-07-2019
-- Description:	Selects the supplier whose BBBEE certificates are about to expire and send emails 
-- =================================================================================================== 
CREATE PROCEDURE [dbo].[BBBEEInformationExpiryReverification] 
 AS 
 BEGIN
	SET NOCOUNT ON;

	 /**********************************************************************************
	***  Select the BBBEE records that have expired   
	***********************************************************************************/ 
	Declare @NoneCertificateTypeID int =  (select top 1  t.CertificateTypeID from MDBBBEECertificateType t where t.[Name] = 'None')
	Declare @CIPCCertificateTypeID int =  (select top 1  t.CertificateTypeID from MDBBBEECertificateType t where t.[Name] = 'B-BBEE Certificate From CIPC')
	Declare @SwornCertificateTypeID int =  (select top 1  t.CertificateTypeID from MDBBBEECertificateType t where t.[Name] = 'Sworn Affidavit')
	Declare @BBBEECertificateTypeID int =  (select top 1  t.CertificateTypeID from MDBBBEECertificateType t where t.[Name] = 'BBBEE Certificate')
	Declare @BBBEEStatusID int = (select top 1 BBBEEStatusID from MDBBBEEStatus   where [Name] = 'Expired') 

	select  
		ROW_NUMBER() over(order by bbbee.MasterBBBEEDetailsID ) as rowNumber
		, bbbee.MasterBBBEEDetailsID
		, linkB.MasterSupplierIdentificationID
		,   CASE   
			  WHEN cType.Code = '02' THEN bbbee.CertificateSignDate
			  ELSE bbbee.CertificateIssueDate
			END as CertificateIssueDate 
		,   CASE   
			  WHEN cType.Code = '02' THEN  convert(varchar, bbbee.SwornAffidavitExpiryDate , 106)
			  ELSE convert(varchar, bbbee.CertificateIssueExpiryDate , 106)
			END as CertificateIssueExpiryDate 
		,cType.Name  as CertificateType  
		,   CASE   
			  WHEN cType.Code = '02' THEN  DATEDIFF(DAY,GETDATE(),bbbee.SwornAffidavitExpiryDate ) 
			  ELSE DATEDIFF(DAY,GETDATE(),CertificateIssueExpiryDate ) 
			END as RemainingDaysBeforeExpiry 
		,[SupplierNumber]
		 into #TMPbbbeeRecords
		from  MasterBBBEEDetails bbbee  
		INNER JOIN LinkMasterSupplierBBBEEDetails linkB on linkB.MasterBBBEEDetailsID = bbbee.MasterBBBEEDetailsID 
		INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = linkB.MasterSupplierIdentificationID
		INNER JOIN MDBBBEECertificateType cType on cType.CertificateTypeID = bbbee.CertificateTypeID 
		LEFT JOIN MDSANASBBBEEVerificationAgency sanas on sanas.SANASBBBEEVerificationAgencyID = bbbee.SANASAccreditedAgencyID 
		
		where cType.CertificateTypeID <> @NoneCertificateTypeID
		and cType.CertificateTypeID <> @CIPCCertificateTypeID
		and bbbee.BBBEEStatusID <> @BBBEEStatusID
	    and (   (DATEDIFF(DAY,GETDATE(),bbbee.CertificateIssueExpiryDate ) < 1 and cType.CertificateTypeID = @BBBEECertificateTypeID ) 
		   or   (DATEDIFF(DAY,GETDATE(),bbbee.SwornAffidavitExpiryDate )   < 1 and cType.CertificateTypeID = @SwornCertificateTypeID )  )  
		 
	/****************************************************************************
	* Now that we have the list of BBBEE records , we need to go through each and everyone and update status  
	*****************************************************************************/  
	declare @index int =0, @max int 
	set @max = (select max(rowNumber) from #TMPbbbeeRecords) 
	while(@index < @max)
		begin

			set @index = @index + 1
 
			DECLARE @rowNumber int 
			DECLARE @SupplierNumber VARCHAR(200)  
			DECLARE @MasterBBBEEDetailsID int = null 
			 
			select 
				@rowNumber = [rowNumber]
				,@SupplierNumber = [SupplierNumber]
				,@MasterBBBEEDetailsID = [MasterBBBEEDetailsID]
			from #TMPbbbeeRecords 
			where @index = rowNumber 


				/*****************************************************************************
				 **************        Set data    *******************************************
				 *****************************************************************************/ 
				Declare @RequestIDOut int   
				Declare @RequestID int = 0 
				Declare @RequestActionID int = ( Select top 1  RequestActionID as RequestActionID from MDRequestAction where [Name] = 'EditBBBEE' ) 
				Declare @RequestStateID int =  (Select top 1 RequestStateID from MDRequestState where [Name] = 'Closed')  
				Declare @CreatedUserID int = (Select top 1 UserID from ContactDetails where Email like 'csd.reverifybatch@treasury.gov.za') 
				Declare @CreateUserID INT = @CreatedUserID
				Declare @CreatedDate datetime = CAST(GETDATE() as datetime)
				Declare @EditUserID int = @CreatedUserID
				Declare @EditDate datetime = CAST(GETDATE() as datetime)
				Declare @SubmitDate datetime = CAST(GETDATE() as datetime)
 
				EXEC AddUpdateRequest 
				 @RequestID = @RequestID  
				,@RequestActionID = @RequestActionID
				,@RequestStateID = @RequestStateID
				,@CreatedUserID = @CreatedUserID
				,@CreatedDate = @CreatedDate
				,@EditUserID = @EditUserID
				,@EditDate = @EditDate
				,@RequestIDOut = @RequestIDOut output 
				,@SubmitDate = @SubmitDate
				 
				Declare @RequestDetailID INT = 0
				Declare @RequestDetailActionID INT = ( Select top 1  RequestActionID as RequestActionID from MDRequestAction where [Name] = 'EditBBBEE' )
				Declare @AllowRemove Bit = 0
				Declare @RequestDetailIDOut INT  
 
				EXEC [AddUpdateRequestDetail]
					@RequestDetailID = @RequestDetailID 
					,@RequestID = @RequestIDOut 
					,@RequestDetailActionID = @RequestDetailActionID 
					,@RequestStateID = @RequestStateID 
					,@CreatedUserID = @CreatedUserID 
					,@CreatedDate = @CreatedDate 
					,@EditUserID = @EditUserID 
					,@EditDate = @EditDate 
					,@RequestDetailIDOut = @RequestDetailIDOut OUTPUT
					,@AllowRemove = @AllowRemove 
 
				Declare @RequestSupplierIdentificationID INT = 0
				Declare @SupplierRequestNumber VARCHAR(11) 
				Declare @SupplierInactiveReason VARCHAR(60)
				Declare @IsAssociated BIT
				Declare @IsActive BIT
				Declare @SupplierInactiveDate DATETIME 
				Declare @MasterSupplierIdentificationID INT = NULL
				Declare @ImportedFrom VARCHAR(250) = NULL
				Declare @OriginalSupplierNumber VARCHAR(500) = NULL
				Declare @RequestSupplierIdentificationIDOut INT  
				Declare @SupplierRequestNumberOut Varchar(50)  
				Declare @HaveBankAccount BIT = NULL
				Declare @SupplierStateID Int = 0
				Declare @TmpExpiryDate DateTime = '1900-01-01'
				Declare @TmpExtendReason Varchar(100) = '' 
				Declare @PMGSupplierStatus Varchar(5) = ''
 
				 --COPY data from the last submitted entry of RSI that's linked to master and closed
				--   select * from RequestSupplierIdentification    where supplierNUmber = 'MAAA0000145' 
				 select 
					 @SupplierRequestNumber = NULL   
					,@SupplierNumber = SupplierNumber  
					,@SupplierInactiveReason = SupplierInactiveReason  
					,@IsAssociated = IsAssociated  
					,@IsActive = IsActive  
					,@SupplierInactiveDate = SupplierInactiveDate   
					,@MasterSupplierIdentificationID = MasterSupplierIdentificationID  
					,@ImportedFrom = null  
					,@OriginalSupplierNumber = null  
					,@HaveBankAccount = HaveBankAccount    
					,@SupplierStateID = SupplierStateID  
					,@TmpExpiryDate = TmpExpiryDate  
					,@TmpExtendReason = TmpExtendReason  
					,@PMGSupplierStatus = PMGSupplierStatus  
				from MasterSupplierIdentification    
				where SupplierNUmber = @SupplierNumber 
				 
				 
				EXEC AddUpdateRequestSupplierIdentification
				 @RequestSupplierIdentificationID = @RequestSupplierIdentificationID
				,@SupplierRequestNumber = ''
				,@SupplierNumber = @SupplierNumber
				,@SupplierInactiveReason = @SupplierInactiveReason
				,@IsAssociated = @IsAssociated
				,@IsActive = @IsActive
				,@SupplierInactiveDate = @SupplierInactiveDate
				,@CreateUserID = @CreateUserID
				,@CreatedDate = @CreatedDate
				,@EditUserID = @EditUserID
				,@EditDate = @EditDate
				,@MasterSupplierIdentificationID = @MasterSupplierIdentificationID
				,@ImportedFrom = @ImportedFrom
				,@OriginalSupplierNumber = @OriginalSupplierNumber
				,@HaveBankAccount = @HaveBankAccount
				,@RequestSupplierIdentificationIDOut = @RequestSupplierIdentificationIDOut OUTPUT
				,@SupplierRequestNumberOut = @SupplierRequestNumberOut OUTPUT
				,@SupplierStateID = @SupplierStateID
				,@TmpExpiryDate = @TmpExpiryDate
				,@TmpExtendReason = @TmpExtendReason
				,@SubmitDate = @SubmitDate
				 
				Declare @RequestBBBEEDetailsID int = 0
				Declare @CertificateTypeID int
				Declare @SectorCharterID int
				Declare @SubSectorCharterID int
				Declare @BBBEEVerificationRegulatorID int
				Declare @CertificateNumber varchar(100)
				Declare @CertificateIssueDate datetime
				Declare @CertificateIssueExpiryDate datetime
				Declare @SwornAffidavitExpiryDate datetime  = '1900-01-01'
				Declare @IsVerified bit
				Declare @VerificationRegulatorName varchar(100)
				Declare @VerificationRegulatorFirmName varchar(100)
				Declare @VerificationRegulatorFirmPracticeNumber varchar(100)
				Declare @VerificationRegulatorStatus varchar(100)
				Declare @BBBEEStatusLevelOfContributorID int
				Declare @BlackOwnership numeric(18,2)
				Declare @BlackWomanOwnership numeric(18,2)
				Declare @BlackYouth numeric(18,2)
				Declare @BlackDisabled numeric(18,2)
				Declare @BlackUnemployed numeric(18,2)
				Declare @BlackMilitaryVeterans numeric(18,2)
				Declare @BlackLivingInRuralAreas numeric(18,2)
				Declare @BlackLivingInTownships numeric(18,2 )
				Declare @IsAcceptUnderstandAffidavid bit
				Declare @ValueAddingSupplier bit
				Declare @AccountingOfficer varchar(100)
				Declare @SAIPANumber varchar(100)
				Declare @SAICANumber varchar(100)
				Declare @CertificateSignByName varchar(100)
				Declare @CertificateSignDate datetime 
				Declare @IRBARegisteredAuditorID int
				Declare @SANASAccreditedAgencyID int
				Declare @OwnershipScore numeric(18,2)
				Declare @ManagementControlScore numeric(18,2)
				Declare @EmploymentEquityScore numeric(18,2)
				Declare @SkillsDevelopmentScore numeric(18,2)
				Declare @PreferentialProcurementScore numeric(18,2)
				Declare @EnterpriseDevelopmentScore numeric(18,2)
				Declare @SocioEconomicDevelopmentScore numeric(18,2)
				Declare @EnterpriseSupplierDevelopmentScore numeric(18,2)
				Declare @LandOwnershipScore numeric(18,2)
				Declare @EmpowermentFinancingScore numeric(18,2)
				Declare @AccessFinancialServicesScore numeric(18,2)
				Declare @EconomicDevelopmentScore numeric(18,2)
				Declare @ForeignOwnershipScore numeric(18,2)
				Declare @EmpoweringSupplier bit
				Declare @LastValidationDate datetime = NULL
				Declare @ValidationStatusID int = NULL
				Declare @RequestBBBEEDetailsIDOut int  
				  
				Select top 1 
				@CertificateTypeID = CertificateTypeID
				,@SectorCharterID = SectorCharterID
				,@SubSectorCharterID = SubSectorCharterID
				,@BBBEEVerificationRegulatorID = BBBEEVerificationRegulatorID
				,@CertificateNumber = CertificateNumber
				,@CertificateIssueDate = CertificateIssueDate
				,@CertificateIssueExpiryDate = CertificateIssueExpiryDate
				,@SwornAffidavitExpiryDate = SwornAffidavitExpiryDate
				,@IsVerified = IsVerified
				,@VerificationRegulatorName = VerificationRegulatorName
				,@VerificationRegulatorFirmName = VerificationRegulatorFirmName
				,@VerificationRegulatorFirmPracticeNumber = VerificationRegulatorFirmPracticeNumber
				,@VerificationRegulatorStatus = VerificationRegulatorStatus
				,@BBBEEStatusLevelOfContributorID = BBBEEStatusLevelOfContributorID
				,@BlackOwnership = BlackOwnership
				,@BlackWomanOwnership = BlackWomanOwnership
				,@BlackYouth = BlackYouth
				,@BlackDisabled = BlackDisabled
				,@BlackUnemployed = BlackUnemployed
				,@BlackMilitaryVeterans = BlackMilitaryVeterans
				,@BlackLivingInRuralAreas = BlackLivingInRuralAreas
				,@BlackLivingInTownships = BlackLivingInTownships
				,@IsAcceptUnderstandAffidavid = IsAcceptUnderstandAffidavid
				,@ValueAddingSupplier = ValueAddingSupplier
				,@AccountingOfficer = AccountingOfficer
				,@SAIPANumber = SAIPANumber
				,@SAICANumber = SAICANumber
				,@CertificateSignByName = CertificateSignByName
				,@CertificateSignDate = CertificateSignDate 
				,@CreatedDate = CreatedDate
				,@CreatedUserID = CreatedUserID
				,@MasterBBBEEDetailsID = MasterBBBEEDetailsID
				,@IRBARegisteredAuditorID = IRBARegisteredAuditorID
				,@SANASAccreditedAgencyID = SANASAccreditedAgencyID
				,@OwnershipScore = OwnershipScore
				,@ManagementControlScore = ManagementControlScore
				,@EmploymentEquityScore = EmploymentEquityScore
				,@SkillsDevelopmentScore = SkillsDevelopmentScore
				,@PreferentialProcurementScore = PreferentialProcurementScore
				,@EnterpriseDevelopmentScore = EnterpriseDevelopmentScore
				,@SocioEconomicDevelopmentScore = SocioEconomicDevelopmentScore
				,@EnterpriseSupplierDevelopmentScore = EnterpriseSupplierDevelopmentScore
				,@LandOwnershipScore = LandOwnershipScore
				,@EmpowermentFinancingScore = EmpowermentFinancingScore
				,@AccessFinancialServicesScore = AccessFinancialServicesScore
				,@EconomicDevelopmentScore = EconomicDevelopmentScore
				,@ForeignOwnershipScore = ForeignOwnershipScore
				,@EmpoweringSupplier = EmpoweringSupplier
				,@LastValidationDate = LastValidationDate
				,@ValidationStatusID = ValidationStatusID 
				,@IsAcceptUnderstandAffidavid = IsAcceptUnderstandAffidavid
				FROM MasterBBBEEDetails where MasterBBBEEDetailsID  = @MasterBBBEEDetailsID 
				 
				EXEC AddUpdateRequestBBBEEDetails 
				 @RequestBBBEEDetailsID = @RequestBBBEEDetailsID
				,@CertificateTypeID = @CertificateTypeID
				,@SectorCharterID = @SectorCharterID
				,@SubSectorCharterID = @SubSectorCharterID
				,@BBBEEVerificationRegulatorID = @BBBEEVerificationRegulatorID
				,@CertificateNumber = @CertificateNumber
				,@CertificateIssueDate = @CertificateIssueDate
				,@CertificateIssueExpiryDate = @CertificateIssueExpiryDate
				,@SwornAffidavitExpiryDate = @SwornAffidavitExpiryDate
				,@IsVerified = @IsVerified
				,@VerificationRegulatorName = @VerificationRegulatorName
				,@VerificationRegulatorFirmName = @VerificationRegulatorFirmName
				,@VerificationRegulatorFirmPracticeNumber = @VerificationRegulatorFirmPracticeNumber
				,@VerificationRegulatorStatus = @VerificationRegulatorStatus
				,@BBBEEStatusLevelOfContributorID = @BBBEEStatusLevelOfContributorID
				,@BlackOwnership = @BlackOwnership
				,@BlackWomanOwnership = @BlackWomanOwnership
				,@BlackYouth = @BlackYouth
				,@BlackDisabled = @BlackDisabled
				,@BlackUnemployed = @BlackUnemployed
				,@BlackMilitaryVeterans = @BlackMilitaryVeterans
				,@BlackLivingInRuralAreas = @BlackLivingInRuralAreas
				,@BlackLivingInTownships = @BlackLivingInTownships
				,@ValueAddingSupplier = @ValueAddingSupplier
				,@AccountingOfficer = @AccountingOfficer
				,@SAIPANumber = @SAIPANumber
				,@SAICANumber = @SAICANumber
				,@CertificateSignByName = @CertificateSignByName
				,@CertificateSignDate = @CertificateSignDate
				,@EditDate = @EditDate
				,@EditUserID = @EditUserID
				,@CreatedDate = @CreatedDate
				,@CreatedUserID = @CreatedUserID
				,@MasterBBBEEDetailsID = @MasterBBBEEDetailsID
				,@IRBARegisteredAuditorID = @IRBARegisteredAuditorID
				,@SANASAccreditedAgencyID = @SANASAccreditedAgencyID
				,@OwnershipScore = @OwnershipScore
				,@ManagementControlScore = @ManagementControlScore
				,@EmploymentEquityScore = @EmploymentEquityScore
				,@SkillsDevelopmentScore = @SkillsDevelopmentScore
				,@PreferentialProcurementScore = @PreferentialProcurementScore
				,@EnterpriseDevelopmentScore = @EnterpriseDevelopmentScore
				,@SocioEconomicDevelopmentScore = @SocioEconomicDevelopmentScore
				,@EnterpriseSupplierDevelopmentScore = @EnterpriseSupplierDevelopmentScore
				,@LandOwnershipScore = @LandOwnershipScore
				,@EmpowermentFinancingScore = @EmpowermentFinancingScore
				,@AccessFinancialServicesScore = @AccessFinancialServicesScore
				,@EconomicDevelopmentScore = @EconomicDevelopmentScore
				,@ForeignOwnershipScore = @ForeignOwnershipScore
				,@EmpoweringSupplier = @EmpoweringSupplier
				,@LastValidationDate = @LastValidationDate
				,@ValidationStatusID = @ValidationStatusID
				,@BBBEEStatusID = @BBBEEStatusID
				,@RequestBBBEEDetailsIDOut = @RequestBBBEEDetailsIDOut OUTPUT
				,@SubmitDate = @SubmitDate  
				,@IsAcceptUnderstandAffidavid = @IsAcceptUnderstandAffidavid
  
				Declare @MasterBBBEEDetailsIDOut int  
				 
				 EXEC AddUpdateMasterBBBEEDetails
				 @MasterBBBEEDetailsID = @MasterBBBEEDetailsID
				,@CertificateTypeID = @CertificateTypeID
				,@SectorCharterID = @SectorCharterID
				,@SubSectorCharterID = @SubSectorCharterID
				,@BBBEEVerificationRegulatorID = @BBBEEVerificationRegulatorID
				,@CertificateNumber = @CertificateNumber
				,@CertificateIssueDate = @CertificateIssueDate
				,@CertificateIssueExpiryDate = @CertificateIssueExpiryDate
				,@SwornAffidavitExpiryDate = @SwornAffidavitExpiryDate
				,@IsVerified = @IsVerified
				,@VerificationRegulatorName = @VerificationRegulatorName
				,@VerificationRegulatorFirmName = @VerificationRegulatorFirmName
				,@VerificationRegulatorFirmPracticeNumber = @VerificationRegulatorFirmPracticeNumber
				,@VerificationRegulatorStatus = @VerificationRegulatorStatus
				,@BBBEEStatusLevelOfContributorID = @BBBEEStatusLevelOfContributorID
				,@BlackOwnership = @BlackOwnership
				,@BlackWomanOwnership = @BlackWomanOwnership
				,@BlackYouth = @BlackYouth
				,@BlackDisabled = @BlackDisabled
				,@BlackUnemployed = @BlackUnemployed
				,@BlackMilitaryVeterans = @BlackMilitaryVeterans
				,@BlackLivingInRuralAreas = @BlackLivingInRuralAreas
				,@BlackLivingInTownships = @BlackLivingInTownships
				,@ValueAddingSupplier = @ValueAddingSupplier
				,@AccountingOfficer = @AccountingOfficer
				,@SAIPANumber = @SAIPANumber
				,@SAICANumber = @SAICANumber
				,@CertificateSignByName = @CertificateSignByName
				,@CertificateSignDate = @CertificateSignDate
				,@EditDate = @EditDate
				,@EditUserID = @EditUserID
				,@CreatedDate = @CreatedDate
				,@CreatedUserID = @CreatedUserID 
				,@IRBARegisteredAuditorID = @IRBARegisteredAuditorID
				,@SANASAccreditedAgencyID = @SANASAccreditedAgencyID
				,@OwnershipScore = @OwnershipScore
				,@ManagementControlScore = @ManagementControlScore
				,@EmploymentEquityScore = @EmploymentEquityScore
				,@SkillsDevelopmentScore = @SkillsDevelopmentScore
				,@PreferentialProcurementScore = @PreferentialProcurementScore
				,@EnterpriseDevelopmentScore = @EnterpriseDevelopmentScore
				,@SocioEconomicDevelopmentScore = @SocioEconomicDevelopmentScore
				,@EnterpriseSupplierDevelopmentScore = @EnterpriseSupplierDevelopmentScore
				,@LandOwnershipScore = @LandOwnershipScore
				,@EmpowermentFinancingScore = @EmpowermentFinancingScore
				,@AccessFinancialServicesScore = @AccessFinancialServicesScore
				,@EconomicDevelopmentScore = @EconomicDevelopmentScore
				,@ForeignOwnershipScore = @ForeignOwnershipScore
				,@EmpoweringSupplier = @EmpoweringSupplier
				,@LastValidationDate = @LastValidationDate
				,@ValidationStatusID = @ValidationStatusID
				,@BBBEEStatusID = @BBBEEStatusID
				,@MasterBBBEEDetailsIDOut = @MasterBBBEEDetailsIDOut OUTPUT
				,@IsAcceptUnderstandAffidavid = @IsAcceptUnderstandAffidavid
				 
				EXEC AddUpdateLinkRequestBBBEEDetails 
					@RequestDetailID = @RequestDetailIDOut
					,@RequestBBBEEDetailsID = @RequestBBBEEDetailsIDOut
  
				EXEC AddUpdateLinkRequestSupplierBBBEEDetails 
					@RequestSupplierIdentificationID =  @RequestSupplierIdentificationIDOut
					,@RequestBBBEEDetailsID = @RequestBBBEEDetailsIDOut
  
				EXEC AddUpdateLinkMasterSupplierBBBEEDetails 
					 @MasterSupplierIdentificationID = @MasterSupplierIdentificationID
					,@MasterBBBEEDetailsID = @MasterBBBEEDetailsID

				-- Update SI 
				UPDATE
                    [dbo].[MasterSupplierIdentification]
                SET  [EditUserID] = @EditUserID
					,[EditDate] = @EditDate 
                WHERE
                    [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID; 
				/****************************************************************************
				*****************************************************************************/ 
		end
		 
	Drop table #TMPbbbeeRecords 
END	 
GO

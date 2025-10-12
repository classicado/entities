USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditRestrictionSI]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE  [dbo].[RPTAuditRestrictionSI] 

@SupplierNumber varchar (11)
,@StartDate DATETIME = NULL
,@EndDate DATETIME  = NULL
,@EffectiveDate DATETIME

AS
    BEGIN
        SET NOCOUNT ON;
		SET ANSI_WARNINGS OFF;
				SET transaction isolation level read uncommitted;


		-- Get Supplier Identification ID --
		DECLARE @MastersupplieridentificationID  INT = (SELECT TOP 1 MasterSupplierIdentificationID 
												 FROM MasterSupplierIdentification 
												WHERE SupplierNumber = @SupplierNumber)

		DECLARE @HistoryStartDate DATETIME = (SELECT TOP 1 CreatedDate FROM MasterSupplierIdentification 
												WHERE suppliernumber = @SupplierNumber)

			-- Get Data --
	DECLARE @SIRestriction table (
	ID  [int] IDENTITY(1,1) NOT NULL,
	RequestSupplierIdentificationID int ,
	Section VARCHAR(100)
	,RestrictedSupplier varchar(50)
	,RestrictionLastVerificationDate DATETIME,
	RestrictionReason varchar(50),
	EditDate DATETIME,
	StatusChange varchar(10) null
	)

	--Insert into @SIRestriction (
	--Section 
	--,RestrictedSupplier
	--,RestrictionLastVerificationDate
	--,RestrictionReason
	--,EditDate 
	--,RequestSupplierIdentificationID
	--)

	--	SELECT DISTINCT 
	--					'SI RESTRICTION HISTORY'  as Section,			
	--					CASE WHEN rsf.Value = 0 THEN 'No' 
	--					WHEN rsf.Value = 1 THEN 'Yes' 
	--					END AS RestrictedSupplier
	--					,r.SubmitDate AS RestrictionLastVerificationDate
	--					,CASE WHEN rsf.Value = 0 THEN rsf.RemoveReason ELSE rsf.RestrictionReason END AS RestrictionReason
	--					,NULL AS EditDate
	--					,rsi.RequestSupplierIdentificationid
	--	FROM RequestSupplierIdentification rsi 
	--	inner join RequestSupplierFlag rsf   WITH (NOLOCK) on rsf.SubsetID = 1 and rsf.SupplierFlagTypeID = 2
	--	--AND rsi.createddate >= @HistoryStartDate
	--	and rsi.MasterSupplierIdentificationID = 8507		
	--	and rsf.RequestSubsetID = rsi.RequestSupplierIdentificationID
	--	inner join LinkRequestSupplier lrs on rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
	--	inner join Request r on r.RequestID = lrs.RequestID and r.RequestStateID = 5
	--	inner join RequestSupplierDetail rsd on rsi.RequestSupplierIdentificationID = rsd.RequestSupplierIdentificationID
	--	left join MasterSupplierDetail msd   WITH (NOLOCK) on msd.MasterSupplierIdentificationID = rsi.MasterSupplierIdentificationID
	--	LEFT  JOIN  MDRestrictedSuppliers mdrs   WITH (NOLOCK) 
	--		  ON (mdrs.IdentificationNumber = CASE  WHEN msd.idtypeid =1	THEN msd.SAIDNumber
	--												WHEN msd.idtypeid =2	THEN msd.ForeignIDNumber
	--												WHEN msd.idtypeid =3	THEN msd.ForeignPassportNumber
	--												WHEN msd.idtypeid =4	THEN msd.SACompanyNumber
	--												WHEN msd.idtypeid =5	THEN msd.ForeignCompanyRegistrationNumber
	--												WHEN msd.idtypeid =6	THEN msd.InternationalSecuritiesIdentificationNumber
	--												WHEN msd.idtypeid =7	THEN msd.SATrustRegistrationNumber
	--												WHEN msd.idtypeid =8	THEN msd.ForeignTrustRegistrationNumber
	--												WHEN msd.idtypeid =9	THEN msd.WorkPermitNumber
	--												WHEN msd.idtypeid =11	THEN msd.NonProfitOrganisationNumber
	--												ELSE msd.SAIDNumber END )									


	Insert into @SIRestriction (
	Section 
	,RestrictedSupplier
	,RestrictionLastVerificationDate
	,RestrictionReason
	,EditDate 
	,RequestSupplierIdentificationID
	)

		SELECT  DISTINCT
					'SI RESTRICTION HISTORY'  as Section,			
					CASE WHEN rsf.Value = 0 THEN 'No' 
					WHEN rsf.Value = 1 THEN 'Yes' 
					END AS RestrictedSupplier
					, CASE WHEN rsf.LastValidationDate = '1900-01-01 00:00:00.000' THEN rsf.EditDate ELSE rsf.EditDate END AS RestrictionLastVerificationDate
					,CASE WHEN rsf.Value = 0 THEN rsf.RemoveReason ELSE rsf.RestrictionReason END AS RestrictionReason
					,NULL AS EditDate
					,msi.MasterSupplierIdentificationID
		FROM requestsupplierflag rsf 
						inner join linkrequestsupplierflag lf on lf.requestsupplierflagid =rsf.RequestSupplierFlagID
						--AND rsf.createddate >= @HistoryStartDate
						inner join RequestDetail rsd on rsd.RequestDetailID =lf.RequestDetailID
						inner join request r on r.RequestID = rsd.RequestID and r.RequestStateID = 5
						and rsf.SubsetID = 1 and rsf.SupplierFlagTypeID = 2
						inner join MasterSupplierIdentification msi 
						on msi.MasterSupplierIdentificationID =  rsf.MasterSubsetID 
						and  rsf.MasterSubsetID = @MastersupplieridentificationID
						inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
						LEFT  JOIN  MDRestrictedSuppliers mdrs   WITH (NOLOCK) 
							  ON (mdrs.IdentificationNumber = CASE  WHEN msd.idtypeid =1	THEN SAIDNumber
												WHEN msd.idtypeid =2	THEN ForeignIDNumber
												WHEN msd.idtypeid =3	THEN ForeignPassportNumber
												WHEN msd.idtypeid =4	THEN SACompanyNumber
												WHEN msd.idtypeid =5	THEN ForeignCompanyRegistrationNumber
												WHEN msd.idtypeid =6	THEN InternationalSecuritiesIdentificationNumber
												WHEN msd.idtypeid =7	THEN SATrustRegistrationNumber
												WHEN msd.idtypeid =8	THEN ForeignTrustRegistrationNumber
												WHEN msd.idtypeid =9	THEN WorkPermitNumber
												WHEN msd.idtypeid =11	THEN NonProfitOrganisationNumber
												ELSE SAIDNumber END )
		ORDER BY RestrictionLastVerificationDate


	 
    SELECT DISTINCT   Section
					 ,RestrictedSupplier
					 ,RestrictionReason
					 ,StatusChange
					 ,RestrictionLastVerificationDate AS RestrictionLastVerificationDate  
	FROM  @SIRestriction
					where ( convert(date,RestrictionLastVerificationDate , 103) <= convert(date,@EffectiveDate , 103) or
						convert(date,RestrictionLastVerificationDate , 103) <= convert(date,@EffectiveDate , 103)
					)
	ORDER BY RestrictionLastVerificationDate desc
 
    SET ANSI_WARNINGS ON;
  END
GO

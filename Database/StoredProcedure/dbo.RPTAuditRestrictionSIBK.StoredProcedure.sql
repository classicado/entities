USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditRestrictionSIBK]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditRestrictionSIBK]

@SupplierNumber varchar (11)
,@StartDate DATETIME = NULL
,@EndDate DATETIME  = NULL

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Supplier Identification ID --
		DECLARE @MastersupplieridentificationID INT = (SELECT TOP 1 MasterSupplierIdentificationID 
												 FROM MasterSupplierIdentification 
												WHERE SupplierNumber = @SupplierNumber)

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

	Insert into @SIRestriction (
	Section 
	,RestrictedSupplier
	,RestrictionLastVerificationDate
	,RestrictionReason
	,EditDate 
	,RequestSupplierIdentificationID
	)


	select DISTINCT 
					'SI RESTRICTION HISTORY'  as Section,			
					CASE WHEN rsf.Value = 0 THEN 'No' 
					WHEN rsf.Value = 1 THEN 'Yes' 
					END AS RestrictedSupplier
					,CASE WHEN rsf.LastValidationDate = '1900-01-01 00:00:00.000' THEN rsd.EditDate ELSE rsd.EditDate END AS RestrictionLastVerificationDate
					,CASE WHEN rsf.Value = 0  THEN NULL
					 ELSE mdrs.Reason END AS RestrictionReason
					,NULL AS EditDate
					,rsi.RequestSupplierIdentificationID
	from RequestSupplierIdentification rsi 
	inner join RequestSupplierDetail rsd   WITH (NOLOCK) on rsd.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
	inner join RequestSupplierFlag rsf   WITH (NOLOCK) on rsf.SubsetID = 1 and rsf.SupplierFlagTypeID = 2
	and rsi.MasterSupplierIdentificationID = @MastersupplieridentificationID
	and rsf.RequestSubsetID = rsi.RequestSupplierIdentificationID
	LEFT  JOIN  MDRestrictedSuppliers mdrs   WITH (NOLOCK) 
		  ON (mdrs.IdentificationNumber = CASE  WHEN rsd.idtypeid =1	THEN SAIDNumber
												WHEN rsd.idtypeid =2	THEN ForeignIDNumber
												WHEN rsd.idtypeid =3	THEN ForeignPassportNumber
												WHEN rsd.idtypeid =4	THEN SACompanyNumber
												WHEN rsd.idtypeid =5	THEN ForeignCompanyRegistrationNumber
												WHEN rsd.idtypeid =6	THEN InternationalSecuritiesIdentificationNumber
												WHEN rsd.idtypeid =7	THEN SATrustRegistrationNumber
												WHEN rsd.idtypeid =8	THEN ForeignTrustRegistrationNumber
												WHEN rsd.idtypeid =9	THEN WorkPermitNumber
												WHEN rsd.idtypeid =11	THEN NonProfitOrganisationNumber
												ELSE SAIDNumber END )
											   AND MDRS.IsActive = 1
		ORDER BY RestrictionLastVerificationDate


	Insert into @SIRestriction (
	Section 
	,RestrictedSupplier
	,RestrictionLastVerificationDate
	,RestrictionReason
	,EditDate 
	,RequestSupplierIdentificationID
	)

		select 
					'SI RESTRICTION HISTORY'  as Section,			
					CASE WHEN rsf.Value = 0 THEN 'No' 
					WHEN rsf.Value = 1 THEN 'Yes' 
					END AS RestrictedSupplier
					, rsf.LastValidationDate  AS RestrictionLastVerificationDate
					,CASE WHEN rsf.Value = 0  THEN NULL
					 ELSE mdrs.Reason END AS RestrictionReason
					,NULL AS EditDate
					,rsi.RequestSupplierIdentificationID
	from RequestSupplierIdentification rsi 
	inner join RequestSupplierFlag rsf   WITH (NOLOCK) on rsf.SubsetID = 1 and rsf.SupplierFlagTypeID = 2
	and rsi.MasterSupplierIdentificationID = @MastersupplieridentificationID
	and rsi.RequestSupplierIdentificationid not in (select RequestSupplierIdentificationID from @SIRestriction)
	and rsf.RequestSubsetID = rsi.RequestSupplierIdentificationID
	left join MasterSupplierDetail msd   WITH (NOLOCK) on msd.MasterSupplierIdentificationID = rsi.MasterSupplierIdentificationID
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
											   AND MDRS.IsActive = 1
	ORDER BY RestrictionLastVerificationDate



	update a
	 set StatusChange = ( CASE WHEN a.RestrictedSupplier =b.RestrictedSupplier THEN 'No'
							WHEN a.RestrictedSupplier <> b.RestrictedSupplier THEN 'Yes'end )
	FROM @SIRestriction a
	inner join @SIRestriction b
	on a.ID = b.ID + 1


		select ID,Section 
		,RestrictedSupplier
		,convert(varchar,RestrictionLastVerificationDate,113)as RestrictionLastVerificationDate
		,RestrictionReason
		,convert(varchar,EditDate,113) as EditDate
		,StatusChange
		 from @SIRestriction
		 --where (StatusChange ='Yes'
		 --OR StatusChange is null)
		 ORDER BY convert(varchar,RestrictionLastVerificationDate,121) DESC
 


  END

GO

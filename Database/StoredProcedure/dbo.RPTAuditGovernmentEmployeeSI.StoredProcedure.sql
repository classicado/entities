USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditGovernmentEmployeeSI]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditGovernmentEmployeeSI]

@SupplierNumber varchar(11)
, @StartDate DATETIME = NULL
,@EndDate DATETIME  = NULL
,@EffectiveDate DATETIME



AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
				
--declare @SupplierNumber varchar(11) = 'maaa0000471'
 select @StartDate =  createddate from mastersupplieridentification where SupplierNumber  = @SupplierNumber and @StartDate >= Createddate
  select @EndDate =  createddate from mastersupplieridentification where SupplierNumber  = @SupplierNumber  and @EndDate >= Createddate

  	DECLARE @MastersupplieridentificationID INT = (SELECT TOP 1 MasterSupplierIdentificationID 
												 FROM MasterSupplierIdentification 
												WHERE SupplierNumber = @SupplierNumber)

		-- Get Data --
	DECLARE @SIGovEmp table (
	ID  [int] IDENTITY(1,1) NOT NULL,
	Section VARCHAR(100)
	,suppliernumber varchar(11) null
	,DPSASupplierFlagType varchar(50)
	,GovernmentEmployee varchar(50)
	,LastVerificationDate DATETIME
	,Department varchar(5000)
	,EditDate DATETIME
	,StatusChange varchar(10) null
	,FomRequestOwnership varchar(10) null
	,FomMasterOwnership varchar(10) null
	)


	Insert into @SIGovEmp (
	Section
	,suppliernumber
	,GovernmentEmployee
	,LastVerificationDate 
	,Department 
	,EditDate
	,FomRequestOwnership
	,FomMasterOwnership)

SELECT 'SI Gov Emp HISTORY '  as Section,
msi.suppliernumber,
					CASE WHEN rsf.Value = 1 THEN 'Yes' 
						WHEN rsf.Value = 0 THEN 'No' 
						END AS GovernmentEmployee
					,Case when rsf.LastValidationDate = '1900-01-01 00:00:00.000' then rsd.EditDate
						  ELSE rsf.LastValidationDate END AS LastVerificationDate,
					CASE WHEN (SELECT  ST1.Department + '; ' AS [text()]
							   FROM RequestGovEmployeeDepartment ST1
							   WHERE ST1.RequestSupplierFlagID = rsf.RequestSupplierFlagID
							   ORDER BY ST1.RequestSupplierFlagID
							   FOR XML PATH ('')) = '' THEN NULL
						WHEN  rsf.Value = 0  THEN NULL
						 ELSE (SELECT  ST1.Department + '; ' AS [text()]
							   FROM RequestGovEmployeeDepartment ST1
							   WHERE ST1.RequestSupplierFlagID = rsf.RequestSupplierFlagID
							   ORDER BY ST1.RequestSupplierFlagID
							   FOR XML PATH ('')) END AS Department
							   ,NULL AS editdate
								,Null  as FomRequestOwnership
								,'Yes' as FomMasterOwnership
						from requestsupplierflag rsf 
						inner join linkrequestsupplierflag lf on lf.requestsupplierflagid =rsf.RequestSupplierFlagID
						--and rsf.createddate >= @HistoryStartDate
						inner join RequestDetail rsd on rsd.RequestDetailID =lf.RequestDetailID
						inner join request r on r.RequestID = rsd.RequestID and r.RequestStateID = 5
						and rsf.SubsetID = 1 and rsf.SupplierFlagTypeID = 1
						inner join MasterSupplierIdentification msi 
						on msi.MasterSupplierIdentificationID =  rsf.MasterSubsetID 
						and  rsf.MasterSubsetID = @MastersupplieridentificationID
						LEFT JOIN RequestGovEmployeeDepartment rged   WITH (NOLOCK) 
						ON rged.RequestSupplierFlagID= rsf.RequestSupplierFlagID
						inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
						--where ( convert(date,msd.EditDate , 103) >= convert(date,@EffectiveDate , 103) or
						--	   convert(date,msd.CreatedDate , 103) >= convert(date,@EffectiveDate , 103)
						--	)


	Insert into @SIGovEmp (
	Section
	,suppliernumber
	,GovernmentEmployee
	,LastVerificationDate 
	,Department 
	,EditDate
	,FomRequestOwnership
	,FomMasterOwnership)

SELECT 'SI Gov Emp HISTORY '  as Section,
						rsi.suppliernumber,
					CASE WHEN rsf.Value = 1 THEN 'Yes' 
						WHEN rsf.Value = 0 THEN 'No' 
						END AS GovernmentEmployee
					,Case when rsf.LastValidationDate = '1900-01-01 00:00:00.000' then rsi.EditDate
						  ELSE rsf.LastValidationDate END AS LastVerificationDate,
					CASE WHEN (SELECT  ST1.Department + '; ' AS [text()]
							   FROM RequestGovEmployeeDepartment ST1
							   WHERE ST1.RequestSupplierFlagID = rsf.RequestSupplierFlagID
							   ORDER BY ST1.RequestSupplierFlagID
							   FOR XML PATH ('')) = '' THEN NULL
						WHEN  rsf.Value = 0  THEN NULL
						 ELSE (SELECT  ST1.Department + '; ' AS [text()]
							   FROM RequestGovEmployeeDepartment ST1
							   WHERE ST1.RequestSupplierFlagID = rsf.RequestSupplierFlagID
							   ORDER BY ST1.RequestSupplierFlagID
							   FOR XML PATH ('')) END AS Department
							   ,NULL AS editdate
								,'Yes'  as FomRequestOwnership
								,Null as FomMasterOwnership

					from RequestSupplierIdentification rsi   WITH (NOLOCK) 
					inner join RequestSupplierFlag rsf   WITH (NOLOCK)  on rsf.SubsetID = 1 and rsf.SupplierFlagTypeID = 1
					--and rsi.createddate >= @HistoryStartDate
					and rsi.MasterSupplierIdentificationID = @MastersupplieridentificationID
					and rsf.RequestSubsetID = rsi.RequestSupplierIdentificationID
			inner join LinkRequestSupplier lrs on rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
			inner join Request r on r.RequestID = lrs.RequestID and r.RequestStateID = 5
			left JOIN  RequestGovEmployeeDepartment mged  WITH (NOLOCK) 
			ON   mged.RequestSupplierFlagID = rsf.RequestSupplierFlagID
			inner join RequestSupplierDetail rsd on rsi.RequestSupplierIdentificationID = rsd.RequestSupplierIdentificationID
			--where ( convert(date,rsd.EditDate , 103) >= convert(date,@EffectiveDate , 103) or
			--		convert(date,rsd.CreatedDate , 103) >= convert(date,@EffectiveDate , 103)
			--	)
				ORDER BY LastVerificationDate desc


	Insert into @SIGovEmp (
	Section
	,suppliernumber
	,GovernmentEmployee
	,LastVerificationDate 
	,Department 
	,EditDate
	,FomRequestOwnership
	,FomMasterOwnership)

SELECT 'SI Gov Emp HISTORY '  as Section,
						rsi.suppliernumber,
					CASE WHEN rsf.Value = 1 THEN 'Yes' 
						WHEN rsf.Value = 0 THEN 'No' 
						END AS GovernmentEmployee
					,Case when rsf.LastValidationDate = '1900-01-01 00:00:00.000' then rsi.EditDate
						  ELSE rsf.LastValidationDate END AS LastVerificationDate,
					CASE WHEN (SELECT  ST1.Department + '; ' AS [text()]
							   FROM masterGovEmployeeDepartment ST1
							   WHERE ST1.masterSupplierFlagID = rsf.masterSupplierFlagID
							   ORDER BY ST1.masterSupplierFlagID
							   FOR XML PATH ('')) = '' THEN NULL
						WHEN  rsf.Value = 0  THEN NULL
						 ELSE (SELECT  ST1.Department + '; ' AS [text()]
							   FROM masterGovEmployeeDepartment ST1
							   WHERE ST1.masterSupplierFlagID = rsf.masterSupplierFlagID
							   ORDER BY ST1.masterSupplierFlagID
							   FOR XML PATH ('')) END AS Department
							   ,NULL AS editdate
								,'Yes'  as FommasterOwnership
								,Null as FomMasterOwnership

					from masterSupplierIdentification rsi   WITH (NOLOCK) 
					inner join masterSupplierFlag rsf   WITH (NOLOCK)  on rsf.SubsetID = 1 and rsf.SupplierFlagTypeID = 1
					and rsi.MasterSupplierIdentificationID = @MastersupplieridentificationID
					and rsf.masterSubsetID = rsi.masterSupplierIdentificationID
			LEFT JOIN  masterGovEmployeeDepartment mged  WITH (NOLOCK) 
			ON   mged.masterSupplierFlagID = rsf.masterSupplierFlagID
			inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = rsi.MasterSupplierIdentificationID
			--where ( convert(date,msd.EditDate , 103) >= convert(date,@EffectiveDate , 103) or
			--		convert(date,msd.CreatedDate , 103) >= convert(date,@EffectiveDate , 103)
			--	)
				ORDER BY LastVerificationDate desc


	DECLARE @SIGovEmpB table (
	ID  [int] IDENTITY(1,1) NOT NULL,
	Section VARCHAR(100)
	,DPSASupplierFlagType varchar(50)
	,GovernmentEmployee varchar(50)
	,LastVerificationDate DATETIME
	,Department varchar(5000)
	,EditDate DATETIME,
	StatusChange varchar(10) null
	)

	insert into @SIGovEmpB (Section
	,DPSASupplierFlagType
	,GovernmentEmployee
	,LastVerificationDate
	,Department
	,EditDate )

	select 	Section
	,DPSASupplierFlagType
	,GovernmentEmployee
	,LastVerificationDate
	,Department
	,EditDate
	from @SIGovEmp order by LastVerificationDate

	SELECT * INTO #SIGovEmpB  FROM @SIGovEmpB 



	update a
	 set StatusChange = ( CASE WHEN a.GovernmentEmployee =b.GovernmentEmployee THEN 'No'
							WHEN (a.GovernmentEmployee <> b.GovernmentEmployee 
								OR a.Department <> b.Department)  THEN 'Yes'end )
	FROM @SIGovEmpB a
	inner join #SIGovEmpB b
	on a.ID = b.ID + 1


	--select * from @SIGovEmp

		select GovernmentEmployee
		,LastVerificationDate AS LastVerificationDate
		,Department 
		,EditDate AS EditDate,StatusChange
		 from @SIGovEmpB
		 where (StatusChange ='Yes'
		 OR StatusChange is null)
		 and ( convert(date,LastVerificationDate , 103) <= convert(date,@EffectiveDate , 103) or
			convert(date,LastVerificationDate , 103) <= convert(date,@EffectiveDate , 103)
		)
		 ORDER BY EditDate DESC, GovernmentEmployee

END
GO

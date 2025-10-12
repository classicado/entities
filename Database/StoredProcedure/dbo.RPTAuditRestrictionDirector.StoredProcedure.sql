USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditRestrictionDirector]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[RPTAuditRestrictionDirector] 

 @SupplierNumber varchar (11)
,@StartDate DATETIME = NULL
,@EndDate DATETIME  = NULL
,@EffectiveDate DATETIME

AS
    BEGIN
        SET NOCOUNT ON;

		SET transaction isolation level read uncommitted;

		-- Get Supplier Identification ID --
		DECLARE @MastersupplieridentificationID INT = (SELECT TOP 1 MasterSupplierIdentificationID 
												 FROM MasterSupplierIdentification 
												WHERE SupplierNumber = @SupplierNumber)

		DECLARE @HistoryStartDate DATETIME = (SELECT TOP 1 CreatedDate FROM MasterSupplierIdentification 
												WHERE suppliernumber = @SupplierNumber)

		IF OBJECT_ID('tempdb..#DirectorRestriction') IS NOT NULL
			DROP TABLE #DirectorRestriction;
		IF OBJECT_ID('tempdb..#RemoveSecretaries') IS NOT NULL
			DROP TABLE #RemoveSecretaries;


		DECLARE @RequestNumber INT
		DECLARE @MasterOwnershipID INT
	
		-- Get Data --
		DECLARE @DirectorRestriction table (
		ID [int] IDENTITY(1,1) NOT NULL
		,Section VARCHAR(100)
		,[Director Name] varchar(5000)
		,RequestOwnershipID int
		,RequestSupplierFlagID int
		,saidnumber varchar(50)
		,RestrictedSupplier  varchar(5000)
		,RestrictionLastVerificationDate  DATETIME
		,RestrictionReason  varchar(5000)
		,StatusChange varchar(10) null
		,RequestOrMaster varchar(10) null
		)

		DECLARE @DirectorRestrictionA table (
		Section VARCHAR(100)
		,[Director Name] varchar(5000)
		,RequestOwnershipID int
		,RequestSupplierFlagID int
		,saidnumber varchar(50)
		,RestrictedSupplier  varchar(5000)
		,RestrictionLastVerificationDate  DATETIME
		,RestrictionReason  varchar(5000)
		,StatusChange varchar(10) null
		,RequestOrMaster varchar(10) null,
		DirectorStatusName VARCHAR(100) null
		)

		DECLARE @DirectorRestrictionAA table (
		Section VARCHAR(100)
		,[Director Name] varchar(5000)
		,RequestOwnershipID int
		,RequestSupplierFlagID int
		,saidnumber varchar(50)
		,RestrictedSupplier  varchar(5000)
		,RestrictionLastVerificationDate  DATETIME
		,RestrictionReason  varchar(5000)
		,StatusChange varchar(10) null
		,RequestOrMaster varchar(10) null,
		DirectorStatusName VARCHAR(100) null
		)

	
		DECLARE @DirectorRestrictionResults table (
				Section VARCHAR(100),
				[Director Name] varchar(5000),
				RestrictedSupplier  varchar(5000),
				RestrictionReason  varchar(5000),
				saidnumber varchar(50),
				RestrictionLastVerificationDate DATETIME,
				DirectorStatusName VARCHAR(100) null
		)


					

							Insert into @DirectorRestrictionA (
										Section
										,[Director Name]
										,RequestOwnershipID
										,RequestSupplierFlagID
										,saidnumber
										,RestrictedSupplier
										,RestrictionLastVerificationDate 
										,RestrictionReason 
										,RequestOrMaster
										,DirectorStatusName
								)   
							SELECT DISTINCT  
											'director RESTRICTION HISTORY' as Section,
											mo.name +' '+ mo.surname as [Director Name],
											rsf.RequestSupplierFlagID,
											r.RequestID,
											CASE WHEN mo.idtypeid = 1	THEN SAIDNumber
													WHEN mo.idtypeid =	2	THEN ForeignIDNUmber
													WHEN mo.idtypeid =	3	THEN ForeignPassportNumber
													WHEN mo.idtypeid =	9	THEN WorkPermitNumber
													END AS saidnumber,											 
								CASE WHEN rsf.Value = 1 THEN 'Yes' 
								WHEN rsf.Value = 0 THEN 'No' END AS RestrictedSupplier
								,R.CreatedDate AS  RestrictionLastVerificationDate
								,CASE WHEN rsf.Value = 0  THEN rsf.RemoveReason	ELSE rsf.RestrictionReason END AS RestrictionReason
								,'Request'
								,(select top 1 s.Name from MasterOwnership o
																left join MDDirectorStatus s on o.DirectorStatusID = s.DirectorStatusID
																where o.MasterOwnershipID = mo.MasterOwnershipID) as DirectorStatusName
									from requestsupplierflag rsf 
								inner join linkrequestsupplierflag lf on lf.requestsupplierflagid =rsf.RequestSupplierFlagID
								inner join RequestDetail rsd on rsd.RequestDetailID =lf.RequestDetailID
								inner join request r on r.RequestID = rsd.RequestID and r.RequestStateID = 5
								and rsf.SubsetID = 6 and rsf.SupplierFlagTypeID = 2
								inner join MasterOwnership mo on mo.MasterOwnershipID = rsf.MasterSubsetID
								inner join LinkMasterSupplierOwnership lmo on lmo.MasterOwnershipID = mo.MasterOwnershipID
								and lmo.MasterSupplierID =  @MastersupplieridentificationID


								Insert into @DirectorRestrictionA (
											Section
											,[Director Name]
											,RequestOwnershipID
											,RequestSupplierFlagID
											,saidnumber
											,RestrictedSupplier
											,RestrictionLastVerificationDate 
											,RestrictionReason 
											,RequestOrMaster
											,DirectorStatusName
								 )   
								SELECT DISTINCT  
												'director RESTRICTION HISTORY' as Section,
												ro.name +' '+ ro.surname as [Director Name],
												msf.RequestSupplierFlagID,
												r.RequestID,
												CASE WHEN ro.idtypeid = 1	THEN SAIDNumber
													 WHEN ro.idtypeid =	2	THEN ForeignIDNUmber
													 WHEN ro.idtypeid =	3	THEN ForeignPassportNumber
													 WHEN ro.idtypeid =	9	THEN WorkPermitNumber
													 END AS saidnumber,											 
									CASE WHEN msf.Value = 1 THEN 'Yes' 
									WHEN msf.Value = 0 THEN 'No' END AS RestrictedSupplier
									,R.CreatedDate AS  RestrictionLastVerificationDate
									,CASE WHEN msf.Value = 0  THEN msf.RemoveReason	ELSE msf.RestrictionReason END AS RestrictionReason
									,'Request'
									,(select top 1 s.Name from RequestOwnership o
																 left join MDDirectorStatus s on o.DirectorStatusID = s.DirectorStatusID
																 where o.RequestOwnershipID = ro.RequestOwnershipID) as DirectorStatusName
																		from RequestOwnership ro  WITH (NOLOCK) 
									INNER JOIN LinkRequestSupplierOwnership lrso   WITH (NOLOCK) 
												ON ro.RequestOwnershipID = lrso.RequestOwnershipID
									INNER JOIN RequestSupplierIdentification rsi    WITH (NOLOCK) 
												ON  rsi.RequestSupplierIdentificationID = lrso.RequestSupplierIdentificationID
									AND rsi.MasterSupplierIdentificationID = @MastersupplieridentificationID
									INNER JOIN RequestSupplierFlag msf   WITH (NOLOCK) 
												ON  ro.RequestOwnershipID = msf.RequestSubsetID
											AND msf.SupplierFlagTypeID = 2  AND msf.SubsetID = 6
								inner join LinkRequestSupplier lrs 
								on rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
								inner join Request r 
								on r.RequestID = lrs.RequestID and r.RequestStateID = 5



					INSERT INTO @DirectorRestrictionA (
					 Section
					,[Director Name]
					,RequestOwnershipID
					,RequestSupplierFlagID
					,saidnumber
					,RestrictedSupplier
					,RestrictionLastVerificationDate 
					,RestrictionReason 
					,RequestOrMaster
					,DirectorStatusName
					) 		
					SELECT	DISTINCT
								
									'director RESTRICTION HISTORY' as Section,
									mo.name +' '+ mo.surname as [Director Name],
									mo.MasterOwnershipID,
									rsf.RequestSupplierFlagID,
									(CASE WHEN mo.idtypeid = 1	THEN SAIDNumber
										 WHEN mo.idtypeid =	2	THEN ForeignIDNUmber
									     WHEN mo.idtypeid =	3	THEN ForeignPassportNumber
									 	 WHEN mo.idtypeid =	9	THEN WorkPermitNumber
										 END) AS saidnumber
									,CASE WHEN rsf.Value = 1 THEN 'Yes' WHEN rsf.Value = 0 THEN 'No' END AS RestrictedSupplier
									,rsf.CreatedDate AS  RestrictionLastVerificationDate
									,CASE WHEN rsf.Value = 0  THEN rsf.RemoveReason	ELSE rsf.RestrictionReason END AS RestrictionReason
									,'Master'
									,(SELECT TOP	1 s.Name from MasterOwnership o
											LEFT JOIN MDDirectorStatus s on o.DirectorStatusID = s.DirectorStatusID
											WHERE o.MasterOwnershipID = mo.MasterOwnershipID) as DirectorStatusName
							from requestsupplierflag rsf 
							inner join linkrequestsupplierflag lf on lf.requestsupplierflagid =rsf.RequestSupplierFlagID
							inner join RequestDetail rsd on rsd.RequestDetailID =lf.RequestDetailID
							inner join request r on r.RequestID = rsd.RequestID and r.RequestStateID = 5
							and rsf.SubsetID = 6 and rsf.SupplierFlagTypeID = 2
							inner join MasterOwnership mo on mo.MasterOwnershipID = rsf.MasterSubsetID
							inner join LinkMasterSupplierOwnership lmo on lmo.MasterOwnershipID = mo.MasterOwnershipID
							and lmo.MasterSupplierID =  @MastersupplieridentificationID
							LEFT JOIN MDRestrictedSuppliers mdrs  WITH (NOLOCK) 
							ON (mdrs.IdentificationNumber = CASE  WHEN mo.idtypeid = 1	THEN SAIDNumber
												WHEN mo.idtypeid =2	THEN ForeignIDNumber
												WHEN mo.idtypeid =3	THEN ForeignPassportNumber
												WHEN mo.idtypeid =9	THEN WorkPermitNumber
												ELSE SAIDNumber END )	
						   ORDER BY rsf.RequestSupplierFlagID DESC				   

				

	SELECT a.[MasterOwnershipID], RequestOrMaster
	Into #RemoveSecretaries
	from 
	(select mo.MasterOwnershipID, CAST((SELECT STUFF((SELECT 
							',' + Y.[Name]
						 FROM [dbo].[MasterOwnershipDirectorType] Z
						 INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
						 WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
						 and z.DirectorTypeID  in (6,8)
						 GROUP BY Y.[Name]
						 ORDER BY Y.[Name]
					FOR XML PATH('')), 1, 1, '')) AS VARCHAR(500)) [DirectorType]
					, CAST((SELECT STUFF((SELECT 
							',' + Y.[Name]
						 FROM [dbo].[MasterOwnershipDirectorType] Z
						 INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
						 WHERE Z.[MasterOwnershipID] = mo.[MasterOwnershipID]
						 GROUP BY Y.[Name]
						 ORDER BY Y.[Name]
					FOR XML PATH('')), 1, 1, '')) AS VARCHAR(500)) [DirectorTypeB]
					,'Master' as RequestOrMaster
		from masterownership mo inner join LinkMasterSupplierOwnership lmso
		on lmso.MasterOwnershipID = mo.MasterOwnershipID
		and lmso.MasterSupplierID = @MastersupplieridentificationID

	union
	select mo.RequestOwnershipID, CAST((SELECT STUFF((SELECT 
							',' + Y.[Name]
						 FROM [dbo].[RequestOwnershipDirectorType] Z
						 INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
						 WHERE Z.[RequestOwnershipID] = mo.[RequestOwnershipID]
						 and z.DirectorTypeID  in (6,8)
						 GROUP BY Y.[Name]
						 ORDER BY Y.[Name]
					FOR XML PATH('')), 1, 1, '')) AS VARCHAR(500)) [DirectorType]
					, CAST((SELECT STUFF((SELECT 
							',' + Y.[Name]
						 FROM [dbo].[RequestOwnershipDirectorType] Z
						 INNER JOIN [dbo].[MDDirectorType] Y ON Y.[DirectorTypeID] = Z.[DirectorTypeID]
						 WHERE Z.[RequestOwnershipID] = mo.[RequestOwnershipID]
						 GROUP BY Y.[Name]
						 ORDER BY Y.[Name]
					FOR XML PATH('')), 1, 1, '')) AS VARCHAR(500)) [DirectorTypeB]
					,'Request' as RequestOrMaster
		from RequestOwnership mo inner join LinkRequestSupplierOwnership lmso
		on lmso.RequestOwnershipID = mo.RequestOwnershipID 
		inner join LinkRequestSupplierOwnership lrso 
		on lrso.RequestOwnershipID = mo.RequestOwnershipID
		inner join RequestSupplierIdentification rsi
		on lrso.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
		and rsi.MasterSupplierIdentificationID = @MastersupplieridentificationID ) a
		where a.DirectorType is not null 
		and a.DirectorType = a.DirectorTypeB
		and (a.DirectorType  in ('Company Secretary') or  a.DirectorType  in ('Secretary (Companies and CC''s)'))
	   

	

		INSERT INTO @DirectorRestrictionResults
		SELECT DISTINCT
				Section,
				[Director Name],
				RestrictedSupplier,
				RestrictionReason,
				saidnumber,
				(RestrictionLastVerificationDate) as 'RestrictionLastVerificationDate',
				DirectorStatusName
		FROM @DirectorRestrictionA y
	


		SELECT DISTINCT  Section
									,[Director Name]
									,saidnumber											 
									,RestrictedSupplier
									,MAX(RestrictionLastVerificationDate) AS RestrictionLastVerificationDate
									,RestrictionReason
									,'Request'
									, DirectorStatusName 
		FROM @DirectorRestrictionResults	
		WHERE ( convert(date,RestrictionLastVerificationDate , 103) <= convert(date,@EffectiveDate , 103) or 
		  convert(date,RestrictionLastVerificationDate , 103) <= convert(date,@EffectiveDate , 103)
		)
		GROUP BY     Section
					,[Director Name]
					,saidnumber											 
					,RestrictedSupplier
					,DirectorStatusName 
					,RestrictionReason
		ORDER BY RestrictionLastVerificationDate DESC ,[Director Name]
 END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditGovEmployeeDirector]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Tax Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTAuditGovEmployeeDirector] 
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

		--DECLARE @HistoryStartDate DATETIME = (SELECT TOP 1 CreatedDate FROM MasterSupplierIdentification 
				--								WHERE suppliernumber = @SupplierNumber)

		-- Get Data --
               DECLARE @DirectorGovEmp table (
              ID [int] IDENTITY(1,1) NOT NULL
              ,Section VARCHAR(100)
              ,[Director Name] varchar(5000)
              ,RequestOwnershipID int
              ,RequestSupplierFlagID int
              ,saidnumber varchar(50)
              ,GovernmentEmployee  varchar(5000)
			  ,MASTERSUBSETID varchar(10) null
              ,LastVerificationDate  DATETIME
              ,Department  varchar(5000)
              ,StatusChange varchar(10) null
			  ,RequestOrMaster varchar(10) null
			  ,DirectorStatusName VARCHAR(100) null
              )

              DECLARE @DirectorGovEmpA table (
               Section VARCHAR(100)
              ,[Director Name] varchar(5000)
              ,RequestOwnershipID int
              ,RequestSupplierFlagID int
              ,saidnumber varchar(50)
              ,GovernmentEmployee  varchar(5000)
			  ,MASTERSUBSETID varchar(10) null
              ,LastVerificationDate  DATETIME
              ,Department  varchar(5000)
              ,StatusChange varchar(10) null
			  ,RequestOrMaster varchar(10) null
			  ,DirectorStatusName VARCHAR(100) null
              )

              INSERT INTO @DirectorGovEmpA (
               Section
              ,[Director Name]
               ,RequestOwnershipID
              ,RequestSupplierFlagID
              ,saidnumber
              ,GovernmentEmployee
			  ,MASTERSUBSETID
              ,LastVerificationDate 
              ,Department 
			  ,RequestOrMaster
			  ,DirectorStatusName
               )


				select   'director Gov Emp HISTORY'  AS Section,
															mo.name + ' '+ mo.surname AS [Director Name],
															mo.MasterOwnershipID,
															rsf.RequestSupplierFlagID,
															CASE WHEN mo.idtypeid = 1  THEN SAIDNumber
																	WHEN mo.idtypeid =  2      THEN ForeignIDNUmber
																	WHEN mo.idtypeid =  3      THEN ForeignPassportNumber
																	WHEN mo.idtypeid =  9      THEN WorkPermitNumber
															END AS    saidnumber
															,CASE WHEN rsf.Value = 1 THEN 'Yes' 
																	WHEN rsf.Value = 0 THEN 'No' 
															END AS    GovernmentEmployee
															,rsf.MasterSubsetID
															,Case when rsf.LastValidationDate = '1900-01-01 00:00:00.000' then rsd.CreatedDate
																ELSE rsf.LastValidationDate END AS LastVerificationDate
											
															,CASE WHEN (SELECT  ST1.Department + '; ' AS [text()]
																			FROM    RequestGovEmployeeDepartment ST1
																			WHERE   ST1.RequestSupplierFlagID = rsf.RequestSupplierFlagID
																			ORDER BY ST1.RequestSupplierFlagID
																			FOR XML PATH ('')) = '' THEN NULL
																	WHEN  rsf.Value = 0  THEN NULL
																	ELSE (SELECT  ST1.Department + '; ' AS [text()]
																			FROM RequestGovEmployeeDepartment ST1
																			WHERE ST1.RequestSupplierFlagID = rsf.RequestSupplierFlagID
																			ORDER BY ST1.RequestSupplierFlagID
																			FOR XML PATH ('')) END AS Department
															,'Master'
															,(select top 1 s.Name from MasterOwnership o
																 left join MDDirectorStatus s on o.DirectorStatusID = s.DirectorStatusID
																 where o.MasterOwnershipID = mo.MasterOwnershipID) as DirectorStatusName
				from requestsupplierflag rsf 
				inner join linkrequestsupplierflag lf on lf.requestsupplierflagid =rsf.RequestSupplierFlagID
				--and rsf.createddate >= @HistoryStartDate
				inner join RequestDetail rsd on rsd.RequestDetailID =lf.RequestDetailID
				inner join request r on r.RequestID = rsd.RequestID and r.RequestStateID = 5
				and rsf.SubsetID = 6 and rsf.SupplierFlagTypeID = 1
				inner join MasterOwnership mo on mo.MasterOwnershipID = rsf.MasterSubsetID
				inner join LinkMasterSupplierOwnership lmo on lmo.MasterOwnershipID = mo.MasterOwnershipID
				and lmo.MasterSupplierID =  @MastersupplieridentificationID
				LEFT JOIN RequestGovEmployeeDepartment rged   WITH (NOLOCK) 
				ON rged.RequestSupplierFlagID= rsf.RequestSupplierFlagID


              INSERT INTO @DirectorGovEmpA (
               Section
              ,[Director Name]
               ,RequestOwnershipID
              ,RequestSupplierFlagID
              ,saidnumber
              ,GovernmentEmployee
			  ,MASTERSUBSETID
              ,LastVerificationDate 
              ,Department 
			  ,RequestOrMaster
			  ,DirectorStatusName
               )

					select   'director Gov Emp HISTORY'  AS Section,
									ro.name + ' '+ ro.surname AS [Director Name],
									ro.RequestOwnershipID,
									msf.RequestSupplierFlagID,
									CASE WHEN ro.idtypeid = 1  THEN SAIDNumber
											WHEN ro.idtypeid =  2      THEN ForeignIDNUmber
											WHEN ro.idtypeid =  3      THEN ForeignPassportNumber
											WHEN ro.idtypeid =  9      THEN WorkPermitNumber
									END AS    saidnumber
									,CASE WHEN msf.Value = 1 THEN 'Yes' 
											WHEN msf.Value = 0 THEN 'No' 
									END AS    GovernmentEmployee
									,msf.MasterSubsetID
									,Case when msf.LastValidationDate = '1900-01-01 00:00:00.000' then ro.CreatedDate
										ELSE msf.LastValidationDate END AS LastVerificationDate
											
									,CASE WHEN (SELECT  ST1.Department + '; ' AS [text()]
													FROM    RequestGovEmployeeDepartment ST1
													WHERE   ST1.RequestSupplierFlagID = msf.RequestSupplierFlagID
													ORDER BY ST1.RequestSupplierFlagID
													FOR XML PATH ('')) = '' THEN NULL
											WHEN  msf.Value = 0  THEN NULL
											ELSE (SELECT  ST1.Department + '; ' AS [text()]
													FROM RequestGovEmployeeDepartment ST1
													WHERE ST1.RequestSupplierFlagID = msf.RequestSupplierFlagID
													ORDER BY ST1.RequestSupplierFlagID
													FOR XML PATH ('')) END AS Department
																,'Request'
															,(select top 1 s.Name from RequestOwnership o
																 left join MDDirectorStatus s on o.DirectorStatusID = s.DirectorStatusID
																 where o.RequestOwnershipID = ro.RequestOwnershipID) as DirectorStatusName
						from RequestOwnership ro  WITH (NOLOCK) 
		INNER JOIN LinkRequestSupplierOwnership lrso   WITH (NOLOCK) 
					ON ro.RequestOwnershipID = lrso.RequestOwnershipID
		INNER JOIN RequestSupplierIdentification rsi    WITH (NOLOCK) 
					ON  rsi.RequestSupplierIdentificationID = lrso.RequestSupplierIdentificationID
				--and rsi.createddate >= @HistoryStartDate
				AND rsi.MasterSupplierIdentificationID = @MastersupplieridentificationID
		INNER JOIN RequestSupplierFlag msf   WITH (NOLOCK) 
					ON  ro.RequestOwnershipID = msf.RequestSubsetID
				AND msf.SupplierFlagTypeID = 1  AND msf.SubsetID = 6
	inner join LinkRequestSupplier lrs 
	on rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
	inner join Request r 
	on r.RequestID = lrs.RequestID and r.RequestStateID = 5
		LEFT JOIN RequestGovEmployeeDepartment mged   WITH (NOLOCK) 
				ON mged.RequestSupplierFlagID= msf.RequestSupplierFlagID


			INSERT INTO @DirectorGovEmpA (
               Section
              ,[Director Name]
               ,RequestOwnershipID
              ,RequestSupplierFlagID
              ,saidnumber
              ,GovernmentEmployee
			  ,MASTERSUBSETID
              ,LastVerificationDate 
              ,Department 
			  ,RequestOrMaster
			  ,DirectorStatusName
               )

					select   'director Gov Emp HISTORY'  AS Section,
									ro.name + ' '+ ro.surname AS [Director Name],
									ro.masterOwnershipID,
									msf.masterSupplierFlagID,
									CASE WHEN ro.idtypeid = 1  THEN SAIDNumber
											WHEN ro.idtypeid =  2      THEN ForeignIDNUmber
											WHEN ro.idtypeid =  3      THEN ForeignPassportNumber
											WHEN ro.idtypeid =  9      THEN WorkPermitNumber
									END AS    saidnumber
									,CASE WHEN msf.Value = 1 THEN 'Yes' 
											WHEN msf.Value = 0 THEN 'No' 
									END AS    GovernmentEmployee
									,msf.MasterSubsetID
									,Case when msf.LastValidationDate = '1900-01-01 00:00:00.000' then ro.CreatedDate
										ELSE msf.LastValidationDate END AS LastVerificationDate
											
									,CASE WHEN (SELECT  ST1.Department + '; ' AS [text()]
													FROM    masterGovEmployeeDepartment ST1
													WHERE   ST1.masterSupplierFlagID = msf.masterSupplierFlagID
													ORDER BY ST1.masterSupplierFlagID
													FOR XML PATH ('')) = '' THEN NULL
											WHEN  msf.Value = 0  THEN NULL
											ELSE (SELECT  ST1.Department + '; ' AS [text()]
													FROM masterGovEmployeeDepartment ST1
													WHERE ST1.masterSupplierFlagID = msf.masterSupplierFlagID
													ORDER BY ST1.masterSupplierFlagID
													FOR XML PATH ('')) END AS Department
																,'Request'
															,(select top 1 s.Name from MasterOwnership o
																 left join MDDirectorStatus s on o.DirectorStatusID = s.DirectorStatusID
																 where o.MasterOwnershipID = ro.masterOwnershipID) as DirectorStatusName
						from MasterOwnership ro  WITH (NOLOCK) 
		INNER JOIN LinkmasterSupplierOwnership lrso   WITH (NOLOCK) 
					ON ro.masterOwnershipID = lrso.masterOwnershipID
		INNER JOIN masterSupplierIdentification rsi    WITH (NOLOCK) 
					ON  rsi.masterSupplierIdentificationID = lrso.mastersupplierid
				AND rsi.MasterSupplierIdentificationID = @MastersupplieridentificationID
		INNER JOIN masterSupplierFlag msf   WITH (NOLOCK) 
					ON  ro.masterOwnershipID = msf.masterSubsetID
				AND msf.SupplierFlagTypeID = 1  AND msf.SubsetID = 6
		LEFT JOIN masterGovEmployeeDepartment mged   WITH (NOLOCK) 
				ON mged.masterSupplierFlagID= msf.MasterSupplierFlagID


select a.[MasterOwnershipID], RequestOrMaster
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


	 DELETE from @DirectorGovEmpA  
	 WHERE CAST(RequestOwnershipID AS varchar(10)) + RequestOrMaster in (SELECT CAST([MasterOwnershipID] AS varchar(10))+RequestOrMaster FROM #RemoveSecretaries )

insert into @DirectorGovEmp (Section ,[Director Name]
               ,RequestOwnershipID,RequestSupplierFlagID ,saidnumber
              ,GovernmentEmployee,MASTERSUBSETID,LastVerificationDate 
              ,Department,RequestOrMaster,DirectorStatusName)
select Section
              ,[Director Name]
               ,RequestOwnershipID
              ,RequestSupplierFlagID
              ,saidnumber
              ,GovernmentEmployee
			  ,MASTERSUBSETID
              ,LastVerificationDate 
              ,Department 
			  ,RequestOrMaster
			  ,DirectorStatusName
			  from @DirectorGovEmpA 
			  ORDER BY [Director Name],LastVerificationDate 

                        select * 
                        into #DirectorGovEmpTemp
                        from @DirectorGovEmp 


                                     update a set a.StatusChange = 'No'
                                    FROM @DirectorGovEmp a
                                    inner join #DirectorGovEmpTemp b
                                    on  a.ID = b.ID + 1 
                                                            and a.saidnumber=b.saidnumber 
                                                            AND a.[Director Name] = b.[Director Name]    
                                                            AND a.GovernmentEmployee = b.GovernmentEmployee


                                    update a set a.StatusChange = 'Yes'
                                    FROM @DirectorGovEmp a
                                    inner join #DirectorGovEmpTemp b
                                    on  a.ID = b.ID + 1 
                                                            and a.saidnumber=b.saidnumber 
                                                            AND ( a.[Director Name] <> b.[Director Name] 
                                                                   OR  a.GovernmentEmployee <> b.GovernmentEmployee )


                                    update a set a.StatusChange = 'Yes'
                                    FROM @DirectorGovEmp a
                                    inner join #DirectorGovEmpTemp b
                                    on  a.ID = b.ID + 1 
                                                            and  a.[Director Name] = b.[Director Name] 
                                                            AND ( a.saidnumber <> b.saidnumber 
                                                                   OR a.GovernmentEmployee <> b.GovernmentEmployee)

									update a set a.StatusChange = 'Yes'
                                    FROM @DirectorGovEmp a
                                    inner join #DirectorGovEmpTemp b
                                    on  a.ID = b.ID + 1 
									AND (a.[Director Name] = b.[Director Name]
									OR a.saidnumber = b.saidnumber)
									AND  a.Department <>  b.Department

              select  id,Section,[Director Name],GovernmentEmployee,
              LastVerificationDate as LastVerificationDate,Department,StatusChange,saidnumber,DirectorStatusName
              from @DirectorGovEmp
              where (StatusChange ='Yes'
              OR StatusChange is null)
			  and ( convert(date,LastVerificationDate , 103) <= convert(date,@EffectiveDate , 103) or
					convert(date,LastVerificationDate , 103) <= convert(date,@EffectiveDate , 103)
			  )
              ORDER BY CONVERT(VARCHAR,LastVerificationDate,121) DESC,[Director Name]

              drop table #DirectorGovEmpTemp
    END
GO

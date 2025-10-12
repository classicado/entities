USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_Directors_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- exec GetBulkFileSubset_Directors_XMLV3 'MAAA0000394'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_Directors_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
  SELECT
                           mo.MasterOwnershipID [DirectorID]
                           ,mo.[Name]
                           ,mo.[Surname]
                           ,mo.[AppointmentDate]
                           ,CASE WHEN mo.[IsActive]= 1 THEN 'true' WHEN mo.[IsActive] = 0 THEN 'false' END AS [IsActive]
                           ,mdco.Code  as CountryTypeCode
                           --,mdco.Name as  [CountryTypeName] -- v2 2017-01-14
                           ,mddt.Code  as IDTypeCode
                           --,mddt.Name as  [IDTypeName] -- v2 2017-01-14
                           ,mds.code as DirectorStatusTypeCode
                           --,mds.Name  [DirectorStatusTypeName] -- v2 2017-01-14
                           ,mo.[SAIDNumber]
                           ,mo.[ForeignIDNumber]
                           ,mo.[ForeignPassportNumber]
                           ,mo.[WorkPermitNumber]
                           ,mo.LastValidationDate  [LastVerificationDate]
						   --fix
                           ,(select mdtp.Code as DirectorTypeCode 
								--,mdtp.Name as DirectorTypeName  -- v2 2017-01-14
								from MasterOwnershipDirectorType mosdt 
                                                INNER JOIN  [dbo].[MDDirectorType] mdtp
                                                ON mosdt.DirectorTypeID = mdtp.DirectorTypeID
                                                where mosdt.MasterOwnershipID = mo.MasterOwnershipID
                                                FOR XML PATH('DirectorType'), ROOT ('DirectorTypes'), ELEMENTS XSINIL, type) -----new
							,CASE WHEN mo.IsOwner= 1 THEN 'true' WHEN mo.IsOwner = 0 THEN 'false' END AS IsOwner -- v2 2017-01-14
						   ,mo.CellphoneNumber -- v2 2017-01-14
						   ,mo.Email -- v2 2017-01-14
						   ,mdg.Code [GenderCode]  -- v2 2017-01-14
						   ,mde.Code [EthnicGroupCode] -- v2 2017-01-14
						   ,mo.OwnershipPercentage -- v2 2017-01-14
						   ,
							(
								SELECT
								( -- v2 2017-01-14
									SELECT mdd.Code as OwnershipDemographicCode
									FROM LinkMasterOwnershipDemographics ld 
									inner join MDDemographics mdd on mdd.DemographicsID=ld.DemographicsID
									WHERE ld.MasterOwnershipID=mo.MasterOwnershipID
									FOR XML PATH('OwnershipDemographic'), ELEMENTS XSINIL, type
								) 
								FOR XML PATH('OwnershipDemographics'), ELEMENTS XSINIL, type
							)
                           ,
								  (SELECT   mdsf.name AS [SupplierFlagType] 
													  ,mdsf.[description] AS [SupplierFlagDescription] 
													  ,Case when msf.Value  = 0 then 'false' when msf.Value  = 1 then 'true' END  AS [SupplierFlagValue] 
													  ,msf.LastValidationDate AS [SupplierFlagLastVerificationDate]
													  ,(
														select (
																SELECT SUBSTRING((
																	select 
																	'; ' + msfd.Department AS [text()] 
																	from MasterGovEmployeeDepartment msfd
																	where 
																		msfd.MasterSupplierFlagID=msf.MasterSupplierFlagID
																					FOR XML PATH(''))
																					, 3, 8000)
																)
														WHERE MDSF.SupplierFlagID=1 -- v2 2017-01-14 -- GovEmp
														FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type

														)
														,(
														select (
																
																	select 
																	'' AS [text()] 
																	
																)
														WHERE MDSF.SupplierFlagID=2 -- v2 2017-01-14 -- Restr
														FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type

														)
														,(
														select (
																SELECT SUBSTRING((
																	select 
																	'; ' + mdsfd.EventCode + ': ' + msfdet.Value AS [text()] 
																	from MasterSupplierFlagDetail msfdet
																	inner join MDSupplierFlagDetail mdsfd on mdsfd.SupplierFlagDetailID=msfdet.SupplierFlagDetailID
																	where 
																		msfdet.MasterSupplierFlagID=msf.MasterSupplierFlagID
																					FOR XML PATH(''))
																					, 3, 8000)
																)
														WHERE MDSF.SupplierFlagID=3 -- v2 2017-01-14 -- SA ID
														FOR XML PATH('SupplierFlagDetail'),ROOT('SupplierFlagDetails'),  ELEMENTS XSINIL, type

														)
                           FROM  MasterSupplierFlag msf
                           INNER JOIN  MDSubset  mdssf
                           ON msf.SubsetID = mdssf.SubsetID
                           AND msf.SubsetID = 6    --SUBSET Directors
                           INNER JOIN LinkMasterSupplierSupplierFlag lmssf
                           ON lmssf.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
                           AND lmssf.MasterSupplierFlagID = msf.MasterSupplierFlagID
                           INNER JOIN LinkMasterSupplierOwnership lmso ON lmso.MasterSupplierID = @MasterSupplierIdentificationID
                           INNER JOIN MasterOwnership mob ON lmso.MasterOwnershipID = mob.MasterOwnershipID
                           AND msf.MasterSubsetID = mob.MasterOwnershipID   ---- for directors
                           AND mob.MasterOwnershipID  = mo.MasterOwnershipID
                           INNER JOIN MDSupplierFlag mdsf
                           ON mdsf.SupplierFlagID = msf.SupplierFlagTypeID
                           FOR XML PATH('DirectorFlag'), ROOT ('DirectorFlags'), ELEMENTS XSINIL, type
                           )
                           --,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
						   ,mdsu.Code [Field1] -- v2 2018-04-17
 						   ,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
						   ,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
						   ,mo.CreatedDate
                           ,mo.[EditDate]
                     FROM [dbo].[MasterOwnership] mo
                     INNER JOIN [dbo].[LinkMasterSupplierOwnership] lmsc   WITH (NOLOCK) 
                     ON  lmsc.[MasterSupplierID] = @MasterSupplierIdentificationID
                     AND lmsc.[MasterOwnershipID] = mo.[MasterOwnershipID]
                     INNER JOIN [dbo].[MDDirectorStatus] mds
                     ON mo.[DirectorStatusID] = mds.DirectorStatusID
                     INNER JOIN [dbo].[MDCountry] mdco
                     ON mo.CountryID =mdco.CountryID
                     INNER JOIN [dbo].[MDIDType] mddt
                     ON mo.IDTypeID = mddt.IDTypeID
					 left join MDGender mdg on mdg.GenderID=mo.GenderID -- v2 2017-01-14
					 left join MDEthnicGroup mde on mde.EthnicGroupID=mo.EthnicGroupID -- v2 2017-01-14
					 LEFT JOIN [dbo].[MDSuburb] mdsu ON mdsu.[SuburbID] = mo.[SuburbID] -- v2 2018-04-17
                   

                     FOR XML PATH('Director'), ROOT ('Directors'),  ELEMENTS XSINIL, type
    
 ) as COL_XML
 
END

GO

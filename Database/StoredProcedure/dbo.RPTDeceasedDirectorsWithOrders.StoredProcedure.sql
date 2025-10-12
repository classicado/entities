USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTDeceasedDirectorsWithOrders]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: <Create Date,,>
-- Description:	List of State Supplier
-- =============================================
CREATE PROCEDURE [dbo].[RPTDeceasedDirectorsWithOrders] 
@Department varchar(600),
@SuperUser varchar(10)

AS
BEGIN


	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		DECLARE		@MyDepartment varchar(600) =@Department
		DECLARE     @MySuperUser varchar(10) = @SuperUser

IF @MySuperUser ='Yes'
BEGIN
SELECT 
       b.[MasterSupplierIdentificationID]
      ,b.[SupplierNumber]
      ,b.LegalName [Supplier Legal Name]
	  ,b.SupplierIdentification
      ,[OrderNumber]
      ,[TotalOrderAmount]
      ,[OrderDate]
      ,mdg.Name  as [Order from which department]  --Organ of State
      ,b.[Director Name]
	  ,b.SAIDNumber
      ,b.DateOfDeath
	  ,b.CellphoneNumber as [Director cellphone number]
	  ,b.[Director email]
	  ,b.[Contact Name]
	  ,b.CellphoneNumber
	  ,b.EmailAddress

FROM [dbo].[MasterSupplierOrders] mo
  inner join 
	(
		select distinct * from 
(
		SELECT DISTINCT
				  A.[MasterSupplierIdentificationID]
				 ,d.Value [VerifiedSAIDNumber]
				 ,c.Name+' '+c.Surname as  [Director Name]
				 , c.SAIDNumber 
				 ,c.CellphoneNumber as [Director cellphone number]
				 ,c.Email as [Director email]
				 ,a.SupplierNumber
				 ,g.LegalName
				 ,MSFD.Value as DateOfDeath
				 --,GE.Designation
				 ,mc.Name +' '+mc.Surname as [Contact Name]
				 ,mc.CellphoneNumber
				 ,mc.EmailAddress 
				 ,CASE WHEN g.IDTYPEID = 1 THEN g.SAIDNumber
			WHEN g.IDTYPEID = 2 THEN g.ForeignIDNumber
			WHEN g.IDTYPEID = 3 THEN g.ForeignPassportNumber
			WHEN g.IDTYPEID = 4 THEN g.SACompanyNumber
			WHEN g.IDTYPEID = 5 THEN g.ForeignCompanyRegistrationNumber
			WHEN g.IDTYPEID = 6 THEN g.InternationalSecuritiesIdentificationNumber	
			WHEN g.IDTYPEID = 7 THEN g.SATrustRegistrationNumber
			WHEN g.IDTYPEID = 8 THEN g.ForeignTrustRegistrationNumber
			WHEN g.IDTYPEID = 9 THEN g.WorkPermitNumber
			WHEN g.IDTYPEID = 10 THEN mdsc.Name
			WHEN g.IDTYPEID = 11 THEN g.NonProfitOrganisationNumber END SupplierIdentification	
		FROM  [dbo].[MasterSupplierFlag] D 
			INNER JOIN [dbo].[MasterSupplierFlagDetail] MSFD 
					ON MSFD.MasterSupplierFlagID = D.MasterSupplierFlagID
				   AND D.[SupplierFlagTypeID] = 3 -- DHA SAID verification 
				   AND D.[SubsetID] = 6  -- Members/Directors
				   AND D.Value = 1
			INNER JOIN [dbo].[MasterOwnership] C ON C.[MasterOwnershipID] = D.[MasterSubsetID]
												AND C.IDTypeID=1 -- SA ID Number
												AND C.IsActive = 1
			INNER JOIN [dbo].[LinkMasterSupplierOwnership] B 
					ON B.[MasterOwnershipID] = C.[MasterOwnershipID]
			INNER JOIN [dbo].[MasterSupplierIdentification] A ON A.MasterSupplierIdentificationID = B.MasterSupplierID
			INNER JOIN [dbo].[MasterSupplierDetail] G ON G.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
				   AND A.[IsActive] = 1
			INNER JOIN LinkMastersupplierContact lmsc on lmsc.MasterSupplierID = a.MasterSupplierIdentificationID
			INNER JOIN MasterContact mc on mc.MasterContactID = lmsc.MasterContactID 
				   AND IsPreferred = 1 
			INNER JOIN MDSupplierClassification MDSC ON mdsc.SupplierClassificationID = g.SupplierClassificationID
	         

		) a
	) b on b.MasterSupplierIdentificationID=mo.MasterSupplierIdentificationID
	   LEFT JOIN MDGovernmentType mdg on mdg.GovernmentTypeID=mo.GovernmentTypeID
	   ORDER BY b.[Director Name],OrderDate desc
END 
ELSE
BEGIN 
SELECT 
       b.[MasterSupplierIdentificationID]
      ,b.[SupplierNumber]
      ,b.LegalName [Supplier Legal Name]
	  ,b.SupplierIdentification
      ,[OrderNumber]
      ,[TotalOrderAmount]
      ,[OrderDate]
      ,mdg.Name  as [Order from which department]  --Organ of State
      ,b.[Director Name]
	  ,b.SAIDNumber
      ,b.DateOfDeath
	  ,b.CellphoneNumber as [Director cellphone number]
	  ,b.[Director email]
	  ,b.[Contact Name]
	  ,b.CellphoneNumber
	  ,b.EmailAddress

FROM [dbo].[MasterSupplierOrders] mo
  inner join 
	(
		select distinct * from 
(
		SELECT DISTINCT
				  A.[MasterSupplierIdentificationID]
				 ,d.Value [VerifiedSAIDNumber]
				 ,c.Name+' '+c.Surname as  [Director Name]
				 , c.SAIDNumber 
				 ,c.CellphoneNumber as [Director cellphone number]
				 ,c.Email as [Director email]
				 ,a.SupplierNumber
				 ,g.LegalName
				 ,MSFD.Value as DateOfDeath
				 --,GE.Designation
				 ,mc.Name +' '+mc.Surname as [Contact Name]
				 ,mc.CellphoneNumber
				 ,mc.EmailAddress 
				 ,CASE WHEN g.IDTYPEID = 1 THEN g.SAIDNumber
			WHEN g.IDTYPEID = 2 THEN g.ForeignIDNumber
			WHEN g.IDTYPEID = 3 THEN g.ForeignPassportNumber
			WHEN g.IDTYPEID = 4 THEN g.SACompanyNumber
			WHEN g.IDTYPEID = 5 THEN g.ForeignCompanyRegistrationNumber
			WHEN g.IDTYPEID = 6 THEN g.InternationalSecuritiesIdentificationNumber	
			WHEN g.IDTYPEID = 7 THEN g.SATrustRegistrationNumber
			WHEN g.IDTYPEID = 8 THEN g.ForeignTrustRegistrationNumber
			WHEN g.IDTYPEID = 9 THEN g.WorkPermitNumber
			WHEN g.IDTYPEID = 10 THEN mdsc.Name
			WHEN g.IDTYPEID = 11 THEN g.NonProfitOrganisationNumber END SupplierIdentification	
		FROM  [dbo].[MasterSupplierFlag] D 
			INNER JOIN [dbo].[MasterSupplierFlagDetail] MSFD 
					ON MSFD.MasterSupplierFlagID = D.MasterSupplierFlagID
				   AND D.[SupplierFlagTypeID] = 3 -- DHA SAID verification 
				   AND D.[SubsetID] = 6  -- Members/Directors
				   AND D.Value = 1
			INNER JOIN [dbo].[MasterOwnership] C ON C.[MasterOwnershipID] = D.[MasterSubsetID]
												AND C.IDTypeID=1 -- SA ID Number
												AND C.IsActive = 1
			INNER JOIN [dbo].[LinkMasterSupplierOwnership] B 
					ON B.[MasterOwnershipID] = C.[MasterOwnershipID]
			INNER JOIN [dbo].[MasterSupplierIdentification] A ON A.MasterSupplierIdentificationID = B.MasterSupplierID
			INNER JOIN [dbo].[MasterSupplierDetail] G ON G.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID]
				   AND A.[IsActive] = 1
			INNER JOIN LinkMastersupplierContact lmsc on lmsc.MasterSupplierID = a.MasterSupplierIdentificationID
			INNER JOIN MasterContact mc on mc.MasterContactID = lmsc.MasterContactID 
				   AND IsPreferred = 1 
			INNER JOIN MDSupplierClassification MDSC ON mdsc.SupplierClassificationID = g.SupplierClassificationID
	         

		) a
	) b on b.MasterSupplierIdentificationID=mo.MasterSupplierIdentificationID
	AND mo.GovernmentTypeID = (SELECT  GovernmentTypeID FROM MDGovernmentType  WHERE name = @MyDepartment)
	   LEFT JOIN MDGovernmentType mdg on mdg.GovernmentTypeID=mo.GovernmentTypeID
	   ORDER BY b.[Director Name],OrderDate desc
END

END
GO

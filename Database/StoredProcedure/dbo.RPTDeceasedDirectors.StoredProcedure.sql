USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTDeceasedDirectors]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: <Create Date,,>
-- Description:	National/Province dropdown
-- =============================================
CREATE PROCEDURE [dbo].[RPTDeceasedDirectors] 

AS
BEGIN


	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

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
		FROM  [dbo].[MasterSupplierFlag] D 
			INNER JOIN [dbo].[MasterSupplierFlagDetail] MSFD 
					ON MSFD.MasterSupplierFlagID = D.MasterSupplierFlagID
				   AND D.[SupplierFlagTypeID] = 3 -- Gov Employee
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
				   order by MSFD.Value desc

END 
GO

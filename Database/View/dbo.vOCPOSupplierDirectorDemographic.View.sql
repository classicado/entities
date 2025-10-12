USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vOCPOSupplierDirectorDemographic]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

--=====================
-- Author:		Jacob Teunissen
-- Create date: 2018-03-23
-- Description:	OCPO BI - View of supplier director incl owner 
-- =============================================

CREATE VIEW [dbo].[vOCPOSupplierDirectorDemographic]
AS
	
	SELECT
                           msi.MasterSupplierIdentificationID
						   ,msi.SupplierNumber
						   ,mo.MasterOwnershipID [DirectorID]
                           ,mdd.Code DemographicCode
                           ,'FuturePlaceHolder' [Field1] 
 						   ,'FuturePlaceHolder' [Field2]
						   ,'FuturePlaceHolder' [Field3]
						   ,mo.CreatedDate
                           ,mo.[EditDate]
                     FROM [dbo].[MasterOwnership] mo
                     INNER JOIN [dbo].[LinkMasterSupplierOwnership] lmsc   WITH (NOLOCK) ON lmsc.[MasterOwnershipID] = mo.[MasterOwnershipID]
					 INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=lmsc.MasterSupplierID
					 INNER JOIN [dbo].[MasterSupplierDetail] msd ON msd.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
					 INNER JOIN LinkMasterOwnershipDemographics LD ON LD.MasterOwnershipID=MO.MasterOwnershipID
					 inner join MDDemographics mdd on mdd.DemographicsID=ld.DemographicsID

GO

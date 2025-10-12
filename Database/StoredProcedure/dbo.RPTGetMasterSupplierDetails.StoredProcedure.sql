USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetMasterSupplierDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-01
-- Description:	Get all supplier details by MasterSupplierIdentificationID
-- Usage:		EXEC [dbo].[GetMasterSupplierDetails] 1
-- =============================================

--select * from MasterSupplierIdentification 
--where SupplierNumber = 'MAAA0000166'
CREATE PROCEDURE [dbo].[RPTGetMasterSupplierDetails] --'MAAA0000166'
    @SupplierNumber varchar(100)
AS
    BEGIN
        SET NOCOUNT ON;

		declare @supplierId int = (select top 1 MasterSupplierIdentificationID
								from MasterSupplierIdentification 
								where SupplierNumber = @SupplierNumber)

        SELECT B.[MasterSupplierIdentificationID]
		   FROM    [dbo].[MasterOwnershipNonNatural]  monn  WITH (NOLOCK)
		INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  lmonn
			   ON  monn.MasterOwnershipNonNaturalID= lmonn.MasterOwnershipNonNaturalID
		INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @supplierId
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
		 INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = monn.CreatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON   cde.UserID = monn.EditUserID
	     INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = lmonn.[MasterSupplierIdentificationID]
						where  monn.[IsActive] = 1
		and B.SupplierClassificationID in (select SupplierClassificationID from MDSupplierClassification where Code in ('05', '06')) 
    END
GO

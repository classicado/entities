USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierOwnershipPercentages]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get SupplierOwnership Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierOwnershipPercentages]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;



 		-- Get Supplier Identification ID --
--declare @SupplierNumber varchar(11) = 'MAAA0000549'

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;
 
 
 SELECT   suppliernumber, sum(mo.OwnershipPercentage) as  OwnershipPercentage
				
				
				
		   FROM    [dbo].[MasterOwnership]  mo  WITH (NOLOCK)
		left JOIN [dbo].[LinkMasterSupplierOwnership]  lmo  
			   ON  mo.MasterOwnershipID= lmo.MasterOwnershipID

		inner JOIN (SELECT
								[MasterSupplierIdentificationID], suppliernumber
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @SupplierIdentificationID
						
							--	AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmo.MasterSupplierID

						   group by msi.Suppliernumber
	
end
GO

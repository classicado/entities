USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTEnterpriseTypeOwnership]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
--exec [RPTSupplierOwnershipInformation]'MAAA0000107','DADDFEAA-2A4E-4203-8E83-C856EDF0A1C6'
-- =======================================================================

CREATE PROCEDURE[dbo].[RPTEnterpriseTypeOwnership]

@SupplierNumber varchar (11)
AS
BEGIN
SET NOCOUNT ON;
SET transaction isolation level read uncommitted;

--Declare @SupplierNumber varchar (11) = 'MAAA0002307'

DECLARE @SupplierIdentificationID INT;
SELECT
@SupplierIdentificationID = [MasterSupplierIdentificationID]
FROM
[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
WHERE
[SupplierNumber] = @SupplierNumber;


select et.Code as EnterpriseType 
from mastersupplierdetail d  
inner join MasterSupplierIdentification  i on i.MasterSupplierIdentificationID = d.MasterSupplierIdentificationID
inner join MDBBBEETotalAnnualTurnover t  on t.TotalAnnualTurnoverID = d.TotalAnnualTurnoverID
inner join MDBBBEEEnterpriseType et on et.EnterpriseTypeID = t.TotalAnnualTurnoverID
where i.MasterSupplierIdentificationID = @SupplierIdentificationID

END
 
GO

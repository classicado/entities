USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[ReturnColludingSuppliers]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create   FUNCTION [dbo].[ReturnColludingSuppliers](@MasterSupplierIdentificationID INT)
RETURNS TABLE
AS
RETURN
(
--this stored proc returns a list of all the possible colluding suppliers by
------using the MasterSupplierIdentificationID from the [DetectCollusionBatch] store proc

    SELECT DISTINCT 
        A.IDTypeID,
        A.MasterOwnershipID,
        msi.SupplierNumber COLLATE Latin1_General_CI_AS AS SupplierNumber,
        COALESCE(A.Name, '') + ' ' + COALESCE(A.Surname, '') COLLATE Latin1_General_CI_AS AS 'Name',
        msd.LegalName COLLATE Latin1_General_CI_AS AS LegalName,
        B.Name COLLATE Latin1_General_CI_AS AS IDTypeDesc,
        CASE 
            WHEN A.IDTypeID = 1 THEN A.SAIDNumber
            WHEN A.IDTypeID = 2 THEN A.ForeignIDNumber
            WHEN A.IDTypeID = 3 THEN A.ForeignPassportNumber
        END COLLATE Latin1_General_CI_AS AS IDNumber
    FROM LinkMasterSupplierOwnership E WITH (NOLOCK)
    INNER JOIN MasterOwnership A WITH (NOLOCK) ON A.MasterOwnershipID = E.MasterOwnershipID
    INNER JOIN MDIDType B WITH (NOLOCK) ON B.IDTypeID = A.IDTypeID
    INNER JOIN MDDirectorStatus d WITH (NOLOCK) ON d.DirectorStatusID = A.DirectorStatusID
    INNER JOIN MasterSupplierIdentification msi WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = E.MasterSupplierID
    INNER JOIN MasterSupplierDetail msd WITH (NOLOCK) ON msi.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID
    INNER JOIN GetSupplierMembers(@MasterSupplierIdentificationID) AS csm ON ---Get list of all the owners
        (csm.SAIDNumber COLLATE Latin1_General_CI_AS = A.SAIDNumber COLLATE Latin1_General_CI_AS AND A.IDTypeID = 1 AND csm.IDTypeID = 1)
        OR (csm.ForeignIDNumber COLLATE Latin1_General_CI_AS = A.ForeignIDNumber COLLATE Latin1_General_CI_AS AND A.IDTypeID = 2 AND csm.IDTypeID = 2)
        OR (csm.ForeignPassportNumber COLLATE Latin1_General_CI_AS = A.ForeignPassportNumber COLLATE Latin1_General_CI_AS AND A.IDTypeID = 3 AND csm.IDTypeID = 3)

   );
GO

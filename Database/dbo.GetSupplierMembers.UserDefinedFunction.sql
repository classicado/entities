USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[GetSupplierMembers]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create   FUNCTION [dbo].[GetSupplierMembers]
(
    @MasterSupplierIdentificationID INT
)
RETURNS @SupplierMembers TABLE
(
    MasterOwnershipID INT,
    SAIDNumber VARCHAR(50) COLLATE Latin1_General_CI_AS,
    ForeignIDNumber VARCHAR(50) COLLATE Latin1_General_CI_AS,
    ForeignPassportNumber VARCHAR(50) COLLATE Latin1_General_CI_AS,
    IDTypeID INT
)
AS
BEGIN

-- this is function to get all the owners/directors of supplying company
-- the owners must be active
    INSERT INTO @SupplierMembers
    SELECT 
        A.MasterOwnershipID,
        A.SAIDNumber COLLATE Latin1_General_CI_AS,
        A.ForeignIDNumber COLLATE Latin1_General_CI_AS,
        A.ForeignPassportNumber COLLATE Latin1_General_CI_AS,
        A.IDTypeID
    FROM LinkMasterSupplierOwnership E WITH(NOLOCK)
    INNER JOIN MasterOwnership A WITH(NOLOCK) ON A.MasterOwnershipID = E.MasterOwnershipID
    INNER JOIN MDIDType B WITH(NOLOCK) ON B.IDTypeID = A.IDTypeID
    INNER JOIN MDDirectorStatus d WITH(NOLOCK) ON d.DirectorStatusID = A.DirectorStatusID
    WHERE E.MasterSupplierID = @MasterSupplierIdentificationID
    AND A.IsActive = 1
    AND d.IsActive = 1;

    RETURN;
END;
GO

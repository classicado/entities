USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOwnershipDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nico Hougaard
-- Create date: 3 July 2015
-- Description:	Selects the details for the specified Ownership
-- =============================================
CREATE PROCEDURE [dbo].[GetOwnershipDetails]
(
    @RequestOwnershipID int,
    @MasterOwnershipID int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        RequestOwnershipID,
        DirectorTypeID,
        CountryID,
        a.IDTypeID,
        DirectorStatusID,
        IDNumber,
        a.SAIDNumber,
        a.ForeignIDNUmber,
        a.ForeignPassportNumber,
        WorkPermitNumber,
        a.Name,
        a.Surname,
        AppointmentDate,
        IsActive,
        a.CeatedUserID,
        CreatedDate,
        a.EditUserID,
        a.EditDate,
        ISNULL (a.MasterOwnershipID, 0) MasterOwnershipID,
        b.Email CreateUser,
		c.Email EditUser
	FROM RequestOwnership a WITH(NOLOCK)
		INNER JOIN ContactDetails b WITH(NOLOCK) ON a.CeatedUserID = B.UserID
		INNER JOIN ContactDetails c WITH(NOLOCK) ON a.EditUserID = c.UserID
	WHERE
		a.RequestOwnershipID = @RequestOwnershipID
        UNION ALL
		SELECT
		'' [RequestOwnershipID],
        DirectorTypeID,
        CountryID,
        a.IDTypeID,
        DirectorStatusID,
        IDNumber,
        a.SAIDNumber,
        a.ForeignIDNUmber,
        a.ForeignPassportNumber,
        WorkPermitNumber,
        a.Name,
        a.Surname,
        AppointmentDate,
        IsActive,
        a.CeatedUserID,
        CreatedDate,
        a.EditUserID,
        a.EditDate,
        MasterOwnershipID,
        b.Email CreateUser,
		c.Email EditUser
		FROM MasterOwnership a WITH(NOLOCK)
			INNER JOIN ContactDetails b WITH(NOLOCK) ON a.CeatedUserID = B.UserID
	INNER JOIN ContactDetails c WITH(NOLOCK) ON a.EditUserID = c.UserID
	WHERE
		MasterOwnershipID = @MasterOwnershipID
END

GO

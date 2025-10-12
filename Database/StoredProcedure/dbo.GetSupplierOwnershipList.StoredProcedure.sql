USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierOwnershipList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nico Hougaard
-- Create date: 2015 / 06 / 26
-- Description:	Selects a list of all RequestOwnership per supplier
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierOwnershipList]
(
	@SearchValue Varchar(500),
	@SupplierIdentificationID INT
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        a.RequestOwnershipID,
		a.IDTypeID,
		b.Name [IDType],
		a.IDNumber,
        a.SAIDNumber,
        a.ForeignIDNUmber,
        a.ForeignPassportNumber,
        a.WorkPermitNumber,
		a.Surname,
		a.Name,
        c.Name [DirectorTypeID],
		d.Name [DirectorStatusID],
		a.AppointmentDate,
        a.IsActive,
		e.Name [RequestStatus],
		ISNULL(a.MasterOwnershipID,0) [MasterOwnershipID]
	FROM RequestOwnership a WITH(NOLOCK)
	INNER JOIN MDIDType b WITH(NOLOCK) ON a.IDTypeID = b.IDTypeID
	INNER JOIN MDDirectorType c WITH(NOLOCK) ON a.DirectorTypeID = c.DirectorTypeID
	INNER JOIN MDDirectorStatus d WITH(NOLOCK) ON a.DirectorStatusID = d.DirectorStatusID
		
	INNER JOIN LinkRequestOwnership f WITH(NOLOCK) ON f.RequestOwnershipID = a.RequestOwnershipID
	INNER JOIN RequestDetail g WITH(NOLOCK) ON f.RequestDetailID = g.RequestDetailID
	INNER JOIN Request j WITH(NOLOCK) ON g.RequestID = j.RequestID
		
	INNER JOIN MDRequestState e WITH(NOLOCK) ON e.RequestStateID = j.RequestStateID AND e.RequestStateID <> 5
	INNER JOIN LinkRequestSupplierOwnership h WITH(NOLOCK) ON a.RequestOwnershipID = h.RequestOwnershipID AND h.RequestSupplierIdentificationID = @SupplierIdentificationID
	UNION ALL
	SELECT
		'' [RequestOwnershipID],
		a.IDTypeID,
		b.Name [IDType],
		a.IDNumber,
        a.SAIDNumber,
        a.ForeignIDNUmber,
        a.ForeignPassportNumber,
        a.WorkPermitNumber,
		a.Surname,
		a.Name,
		c.Name [MDDirectorType],
		d.Name [MDDirectorStatus],
		a.AppointmentDate,
		a.IsActive,
		iif(a.IsActive = 1, 'Active', 'Inactive') [RequestStatus],
		a.MasterOwnershipID
	FROM MasterOwnership a WITH(NOLOCK)
	INNER JOIN MDIDType b WITH(NOLOCK) ON a.IDTypeID = b.IDTypeID
	INNER JOIN MDDirectorType c WITH(NOLOCK) ON a.DirectorTypeID = c.DirectorTypeID
	INNER JOIN MDDirectorStatus d WITH(NOLOCK) ON a.DirectorStatusID = d.DirectorStatusID 
	INNER JOIN LinkMasterSupplierOwnership e WITH(NOLOCK) ON e.MasterOwnershipID = a.MasterOwnershipID AND e.MasterSupplierID = @SupplierIdentificationID
END
GO

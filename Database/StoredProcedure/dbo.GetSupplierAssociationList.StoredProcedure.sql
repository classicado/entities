USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierAssociationList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- [GetSupplierAssociationList] 35, 5
CREATE PROC [dbo].[GetSupplierAssociationList]
(
	@RequestSupplierIdentificationID INT,
	@MasterSupplierIdentificationID INT
)
AS
BEGIN
	SET NOCOUNT ON;
	set transaction isolation level read uncommitted;

	--You&Your = from the supplier perspective
	IF OBJECT_ID('tempdb..#YourRequests') IS NOT NULL
	DROP TABLE #YourRequests;

	IF OBJECT_ID('tempdb..#YourAssociationRequests') IS NOT NULL
		DROP TABLE #YourAssociationRequests; 

	IF OBJECT_ID('tempdb..#YourMasters') IS NOT NULL
		DROP TABLE #YourMasters; 
	
	--IF OBJECT_ID('tempdb..#HitList') IS NOT NULL
	--	DROP TABLE #HitList; 

	
	--All your Requests!
		SELECT RSA.RequestAssociationID[AssociationID], 
		0[MasterAssociationID],RSA.RequestSupplierIdentificationIDRequestor[SupplierIdentificationIDRequestor],RSA.RequestSupplierIdentificationIDRequested[SupplierIdentificationIDRequested],
		CONVERT(VARCHAR,RSIA.SupplierNumber)[SupplierNumber], --Your Number
		CASE --If there is a master id it needs to get your Master data legal name else get the request detail legal name
		WHEN RSIB.MasterSupplierIdentificationID  = 0 THEN
			(SELECT LegalName FROM RequestSupplierDetail WHERE RequestSupplierIdentificationID = @RequestSupplierIdentificationID)
		WHEN RSIB.MasterSupplierIdentificationID > 0 THEN 
			(SELECT LegalName FROM MasterSupplierDetail WHERE MasterSupplierIdentificationID = RSIB.MasterSupplierIdentificationID)
		END [Association], -- You
		(SELECT LegalName FROM MasterSupplierDetail WHERE MasterSupplierIdentificationID = RSIA.MasterSupplierIdentificationID)[SupplierName], --Supplier you want to associate with
		MDA.Name[AssociationType], 
		MDAS.Name[AssociationStatus],
		'Requestor'[RFlag],
		RSA.AssociationStatusID
		INTO #YourRequests
		FROM RequestSupplierAssociation RSA WITH (NOLOCK)
		INNER JOIN RequestSupplierIdentification RSIA WITH (NOLOCK) ON RSA.RequestSupplierIdentificationIDRequested = RSIA.RequestSupplierIdentificationID
		INNER JOIN RequestSupplierIdentification RSIB WITH (NOLOCK) ON RSA.RequestSupplierIdentificationIDRequestor = RSIB.RequestSupplierIdentificationID
		INNER JOIN LinkRequestSupplier LRS WITH (NOLOCK) ON LRS.RequestSupplierIdentificationID = RSIB.RequestSupplierIdentificationID
		INNER JOIN Request R WITH (NOLOCK) ON r.RequestID = LRS.RequestID
		INNER JOIN MDAssociation MDA WITH (NOLOCK) ON MDA.AssociationID = RSA.AssociationTypeID
		INNER JOIN MDAssociationStatus MDAS WITH (NOLOCK) ON MDAS.AssociationStatusID = RSA.AssociationStatusID
		WHERE RSA.RequestSupplierIdentificationIDRequestor = @RequestSupplierIdentificationID
		AND R.RequestStateID <> 5 --Dont show closed requests 
		AND  RSA.AssociationStatusID < 2 --Dont show status updates requests,only show new pending requests.
	
	--People that want to associate with you!
		SELECT 0[AssociationID], 
		MSA.MasterAssociationID [MasterAssociationID],MSA.MasterSupplierIdentificationIDRequestor[SupplierIdentificationIDRequestor],MSA.MasterSupplierIdentificationIDRequested[SupplierIdentificationIDRequested],
		CONVERT(VARCHAR,MSIA.SupplierNumber)[SupplierNumber],
		MSD.LegalName [Association],
		(SELECT LegalName FROM MasterSupplierDetail WHERE MasterSupplierIdentificationID = MSA.MasterSupplierIdentificationIDRequestor)[SupplierName],
		MDA.Name[AssociationType], 
		MDAS.Name[AssociationStatus],
		'Requested'[Flag],
		MSA.AssociationStatusID
		INTO #YourAssociationRequests
		FROM MasterSupplierAssociation MSA WITH (NOLOCK)
		INNER JOIN MasterSupplierIdentification MSIA WITH (NOLOCK) ON MSA.MasterSupplierIdentificationIDRequestor = MSIA.MasterSupplierIdentificationID --Where You Are the <<<Requested>>>!!!!^%$&^@#$&^
		INNER JOIN MDAssociation MDA WITH (NOLOCK) ON MDA.AssociationID = MSA.AssociationTypeID
		INNER JOIN MDAssociationStatus MDAS WITH (NOLOCK) ON MDAS.AssociationStatusID = MSA.AssociationStatusID
		INNER JOIN MasterSupplierDetail MSD WITH (NOLOCK) ON MSA.MasterSupplierIdentificationIDRequested = MSD.MasterSupplierIdentificationID
		WHERE MSA.MasterSupplierIdentificationIDRequested = @MasterSupplierIdentificationID
		and MSA.AssociationStatusID NOT IN (4,3) --Disassociated,Declined

	--Your Masters
		SELECT 0[AssociationID],
		MSA.MasterAssociationID [MasterAssociationID], MSA.MasterSupplierIdentificationIDRequestor[SupplierIdentificationIDRequestor],MSA.MasterSupplierIdentificationIDRequested[SupplierIdentificationIDRequested],
		CONVERT(VARCHAR,MSIA.SupplierNumber)[SupplierNumber],
		MSD.LegalName [Association],
		(SELECT LegalName FROM MasterSupplierDetail WHERE MasterSupplierIdentificationID = MSA.MasterSupplierIdentificationIDRequested)[SupplierName],
		MDA.Name[AssociationType], 
		MDAS.Name[AssociationStatus],
		'Requestor'[RFlag],
		MSA.AssociationStatusID
		INTO #YourMasters
		FROM MasterSupplierAssociation MSA WITH (NOLOCK)
		INNER JOIN MasterSupplierIdentification MSIA WITH (NOLOCK) ON MSA.MasterSupplierIdentificationIDRequested = MSIA.MasterSupplierIdentificationID --Where You Are the <<<Requestor>>>!!!!^%$&^@#$&^
		INNER JOIN MDAssociation MDA WITH (NOLOCK) ON MDA.AssociationID = MSA.AssociationTypeID
		INNER JOIN MDAssociationStatus MDAS WITH (NOLOCK) ON MDAS.AssociationStatusID = MSA.AssociationStatusID
		INNER JOIN MasterSupplierDetail MSD WITH (NOLOCK) ON MSA.MasterSupplierIdentificationIDRequestor = MSD.MasterSupplierIdentificationID
		WHERE MSA.MasterSupplierIdentificationIDRequestor = @MasterSupplierIdentificationID
		and MSA.AssociationStatusID NOT IN (4,3) --Disassociated,Declined

		SELECT * FROM #YourRequests
		UNION ALL
		SELECT * FROM #YourAssociationRequests
		UNION ALL
		SELECT * FROM #YourMasters

END
GO

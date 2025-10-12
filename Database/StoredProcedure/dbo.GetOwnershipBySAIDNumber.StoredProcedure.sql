USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOwnershipBySAIDNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestOwnership
-- =============================================
CREATE PROCEDURE [dbo].[GetOwnershipBySAIDNumber]
    @RequestSupplierIdentificationID INT
   ,@MasterSupplierIdentificationID INT
   ,@SAIDNumber VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

	IF (@RequestSupplierIdentificationID > 0)
		SELECT
			a.[RequestOwnershipID]
			,ISNULL(a.[MasterOwnershipID], 0) [MasterOwnershipID]
			--,a.[IsRegistered]
			--,a.[IDTypeID]
			--,a.[IDNumber]
			--,a.[SAIDNumber]
			--,a.[ForeignPassportNumber]
			--,a.[WorkPermitNumber]
			--,a.[ForeignIDNUmber]
			--,a.[CountryID]
			--,a.[Name]
			--,a.[Surname]
			--,a.[DirectorStatusID]
			--,a.[AppointmentDate]
			--,a.[IsActive]
			--,a.[CeatedUserID]
			--,a.[CreatedDate]
			--,a.[EditUserID]
			,a.[EditDate]
		FROM
			[dbo].[RequestOwnership] a WITH (NOLOCK)
		INNER JOIN [dbo].[LinkRequestSupplierOwnership] F WITH (NOLOCK) ON F.[RequestOwnershipID] = A.[RequestOwnershipID]
												AND F.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
		INNER JOIN [dbo].[LinkRequestOwnership] C WITH (NOLOCK) ON C.[RequestOwnershipID] = A.[RequestOwnershipID]
		INNER JOIN [dbo].[RequestDetail] D WITH (NOLOCK) ON D.[RequestDetailID] = C.[RequestDetailID]
															AND D.[RequestStateID] <> 5
		--INNER JOIN [dbo].[MDRequestState] E WITH (NOLOCK) ON E.[RequestStateID] = D.[RequestStateID]
        
		WHERE
			A.[SAIDNumber] = @SAIDNumber;
	ELSE
		SELECT
			0 RequestOwnershipID,
			a.MasterOwnershipID,
			--a.IsRegistered,
			--a.IDTypeID,
			--a.IDNumber,
			--a.SAIDNumber,
			--a.ForeignPassportNumber,
			--a.WorkPermitNumber,
			--a.ForeignIDNUmber,
			--a.CountryID,
			--a.Name,
			--a.Surname,
			--a.DirectorStatusID,
			--a.AppointmentDate,
			--a.IsActive,
			--a.CeatedUserID,
			--a.CreatedDate,
			--a.EditUserID,
			a.EditDate
		FROM
			[dbo].[MasterOwnership] a WITH(NOLOCK)
			INNER JOIN [dbo].[LinkMasterSupplierOwnership] F WITH(NOLOCK) ON F.[MasterOwnershipID] = A.[MasterOwnershipID]
			AND F.[MasterSupplierID] = @MasterSupplierIdentificationID
				
			--LEFT JOIN (SELECT ro.MasterOwnershipID
			--			FROM RequestOwnership ro WITH(NOLOCK)
			--			INNER JOIN [dbo].[LinkRequestOwnership] lro WITH(NOLOCK) ON lro.RequestOwnershipID = ro.RequestOwnershipID
			--			INNER JOIN [dbo].[RequestDetail] rd WITH(NOLOCK)ON rd.[RequestDetailID] = lro.[RequestDetailID] AND rd.RequestStateID <> 5) l ON l.MasterOwnershipID = a.MasterOwnershipID 
		WHERE
			A.SAIDNumber = @SAIDNumber;
			--AND l.MasterOwnershipID is null
END
GO

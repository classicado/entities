USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOwnershipIndividualSIImport]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestOwnership
-- =============================================


CREATE PROCEDURE [dbo].[GetOwnershipIndividualSIImport] 
	  @RequestSupplierIdentificationID int, @MasterSupplierIdentificationID int, @SAIDNumber varchar(50), @ForeignIDNUmber varchar(50), @ForeignPassportNumber varchar(50), @IDTypeID int
AS
BEGIN
	SET NOCOUNT ON;
	CREATE TABLE #ownershipReqMas
	( 
				 RequestOwnershipID int NULL, MasterOwnershipID int NULL, EditDate datetime NULL, LastValidationDate datetime NULL
	);
	
	INSERT INTO #ownershipReqMas
		   SELECT a.[RequestOwnershipID], ISNULL(a.[MasterOwnershipID], 0) AS [MasterOwnershipID], a.[EditDate], a.[LastValidationDate]
		   FROM [dbo].[RequestOwnership] AS a WITH (NOLOCK)
				INNER JOIN
				[dbo].[LinkRequestSupplierOwnership] AS F WITH (NOLOCK)
				ON F.[RequestOwnershipID] = A.[RequestOwnershipID] AND 
				   F.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID AND 
				   @RequestSupplierIdentificationID > 0
				INNER JOIN
				[dbo].[LinkRequestOwnership] AS C WITH (NOLOCK)
				ON C.[RequestOwnershipID] = A.[RequestOwnershipID]
				INNER JOIN
				[dbo].[RequestDetail] AS D WITH (NOLOCK)
				ON D.[RequestDetailID] = C.[RequestDetailID]
				INNER JOIN
				[dbo].Request AS R WITH (nolock)
				ON R.RequestID = D.RequestID AND 
				   R.[RequestStateID] <> 5
		   WHERE A.[IsSIImport] = 1;

	INSERT INTO #ownershipReqMas
		   SELECT a.[RequestOwnershipID], ISNULL(a.[MasterOwnershipID], 0) AS [MasterOwnershipID], a.[EditDate], a.[LastValidationDate]
		   FROM [dbo].[RequestOwnership] AS a WITH (NOLOCK)
				INNER JOIN
				[dbo].[LinkRequestSupplierOwnership] AS F WITH (NOLOCK)
				ON F.[RequestOwnershipID] = A.[RequestOwnershipID] AND 
				   F.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID AND 
				   @RequestSupplierIdentificationID > 0
				INNER JOIN
				[dbo].[LinkRequestOwnership] AS C WITH (NOLOCK)
				ON C.[RequestOwnershipID] = A.[RequestOwnershipID]
				INNER JOIN
				[dbo].[RequestDetail] AS D WITH (NOLOCK)
				ON D.[RequestDetailID] = C.[RequestDetailID]
				INNER JOIN
				[dbo].Request AS R WITH (nolock)
				ON R.RequestID = D.RequestID AND 
				   R.[RequestStateID] <> 5
				   WHERE 
				   (
						(A.[IDTypeID] = 1 AND ISNULL(A.[SAIDNumber], '') = ISNULL(@SAIDNumber, '')) OR
						(A.[IDTypeID] = 2 AND ISNULL(A.[ForeignIDNUmber], '') = ISNULL(@ForeignIDNUmber, '')) OR
						(A.[IDTypeID] = 3 AND ISNULL(A.[ForeignPassportNumber], '') = ISNULL(@ForeignPassportNumber, ''))
				   )
				 AND a.RequestOwnershipID NOT IN
				 (
					SELECT RequestOwnershipID 
					FROM #ownershipReqMas
				 );
				 
	INSERT INTO #ownershipReqMas
		   SELECT 0 AS RequestOwnershipID, a.MasterOwnershipID, a.EditDate, a.[LastValidationDate]
		   FROM [dbo].[MasterOwnership] AS a WITH (NOLOCK)
				INNER JOIN
				[dbo].[LinkMasterSupplierOwnership] AS F WITH (NOLOCK)
				ON F.[MasterOwnershipID] = A.[MasterOwnershipID] AND 
				   F.[MasterSupplierID] = @MasterSupplierIdentificationID AND 
				   @MasterSupplierIdentificationID > 0
		   WHERE A.[IsSIImport] = 1  AND 
				 a.MasterOwnershipID NOT IN
		   (
			   SELECT MasterOwnershipID
			   FROM #ownershipReqMas
		   );

	INSERT INTO #ownershipReqMas
		   SELECT 0 AS RequestOwnershipID, a.MasterOwnershipID, a.EditDate, a.[LastValidationDate]
		   FROM [dbo].[MasterOwnership] AS a WITH (NOLOCK)
				INNER JOIN
				[dbo].[LinkMasterSupplierOwnership] AS F WITH (NOLOCK)
				ON F.[MasterOwnershipID] = A.[MasterOwnershipID] AND 
				   F.[MasterSupplierID] = @MasterSupplierIdentificationID AND 
				   @MasterSupplierIdentificationID > 0
				   WHERE 
				   (
						(A.[IDTypeID] = 1 AND ISNULL(A.[SAIDNumber], '') = ISNULL(@SAIDNumber, '')) OR
						(A.[IDTypeID] = 2 AND ISNULL(A.[ForeignIDNUmber], '') = ISNULL(@ForeignIDNUmber, '')) OR
						(A.[IDTypeID] = 3 AND ISNULL(A.[ForeignPassportNumber], '') = ISNULL(@ForeignPassportNumber, ''))
				   )AND 
					 a.MasterOwnershipID NOT IN
				   (
					   SELECT MasterOwnershipID
					   FROM #ownershipReqMas
				   );
	SELECT *
	FROM #ownershipReqMas;
END;
GO

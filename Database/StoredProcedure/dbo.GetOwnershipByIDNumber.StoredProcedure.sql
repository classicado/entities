USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOwnershipByIDNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestOwnership
-- =============================================


CREATE PROCEDURE [dbo].[GetOwnershipByIDNumber] 
	  @RequestSupplierIdentificationID int, @MasterSupplierIdentificationID int, @SAIDNumber varchar(50), @ForeignIDNUmber varchar(50), @ForeignPassportNumber varchar(50), @IDTypeID int,
	  @SACompanyRegistrationNumber varchar(50),
	  @NonProfitOrganisationNumber varchar(50),
	  @SATrustNumber varchar(50)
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
		   WHERE A.[IDTypeID] = @IDTypeID AND 
				 ( ISNULL(A.[SAIDNumber], '') = ISNULL(@SAIDNumber, '') AND 
				   ISNULL(A.[ForeignIDNUmber], '') = ISNULL(@ForeignIDNUmber, '') AND 
				   ISNULL(A.[ForeignPassportNumber], '') = ISNULL(@ForeignPassportNumber, '') AND
				   ISNULL(A.[SACompanyRegistrationNumber], '') = ISNULL(@SACompanyRegistrationNumber, '')   AND
				   ISNULL(A.[NonProfitOrganisationNumber], '') = ISNULL(@NonProfitOrganisationNumber, '')   AND
				   ISNULL(A.[SATrustNumber], '') = ISNULL(@SATrustNumber, '')  
				 );
	INSERT INTO #ownershipReqMas
		   SELECT 0 AS RequestOwnershipID, a.MasterOwnershipID, a.EditDate, a.[LastValidationDate]
		   FROM [dbo].[MasterOwnership] AS a WITH (NOLOCK)
				INNER JOIN
				[dbo].[LinkMasterSupplierOwnership] AS F WITH (NOLOCK)
				ON F.[MasterOwnershipID] = A.[MasterOwnershipID] AND 
				   F.[MasterSupplierID] = @MasterSupplierIdentificationID AND 
				   @MasterSupplierIdentificationID > 0
		   WHERE A.[IDTypeID] = @IDTypeID AND 
				 ( ISNULL(A.[SAIDNumber], '') = ISNULL(@SAIDNumber, '') AND 
				   ISNULL(A.[ForeignIDNUmber], '') = ISNULL(@ForeignIDNUmber, '') AND 
				   ISNULL(A.[ForeignPassportNumber], '') = ISNULL(@ForeignPassportNumber, '') AND
				   ISNULL(A.[SACompanyRegistrationNumber], '') = ISNULL(@SACompanyRegistrationNumber, '') AND
				   ISNULL(A.[NonProfitOrganisationNumber], '') = ISNULL(@NonProfitOrganisationNumber, '') AND
				   ISNULL(A.[SATrustNumber], '') = ISNULL(@SATrustNumber, '')      
				 ) AND 
				 a.MasterOwnershipID NOT IN
		   (
			   SELECT MasterOwnershipID
			   FROM #ownershipReqMas
		   );
	SELECT *
	FROM #ownershipReqMas;
END;
GO

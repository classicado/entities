USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierAssociation]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Association Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierAssociation]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
--declare @SupplierNumber varchar (11) = 'MAAA0000156'
		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;


		IF OBJECT_ID('tempdb..#MasterAssociation') IS NOT NULL
			DROP TABLE #MasterAssociation;
		IF OBJECT_ID('tempdb..#MasterAssociationPvt') IS NOT NULL
			DROP TABLE #MasterAssociationPvt;

		-- Get Data --

		SELECT     
					 msa.[MasterAssociationID]
					,CASE WHEN msa.MasterSupplierIdentificationIDRequestor = @SupplierIdentificationID 
						THEN  msdled.[LegalName]  END AS [LegalName]
					,mdas.Name AS [AssociationType]
					,mdast.Name AS [AssociationStatus]
					,cdc.Email AS CreatedUser
					,CONVERT(varchar, msa.CreatedDate,113) AS CreatedDate
					,cde.Email AS EditUser
					,CONVERT(varchar, msa.EditDate, 113) AS EditDate
			into #MasterAssociation
			  FROM   [dbo].[MasterSupplierAssociation] msa  (nolock)
		INNER JOIN   [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
			   ON    msi.MasterSupplierIdentificationID = msa.MasterSupplierIdentificationIDRequestor
		INNER JOIN   dbo.MasterSupplierDetail msdl
			   ON    msdl.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			  AND    msi.MasterSupplierIdentificationID = @SupplierIdentificationID
			--  AND    msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
		INNER JOIN   dbo.MasterSupplierDetail msdled  WITH (NOLOCK)
			   ON    msdled.MasterSupplierIdentificationID = msa.MasterSupplierIdentificationIDRequested
		INNER JOIN   [dbo].[MDAssociation] mdas  WITH (NOLOCK)
			   ON    mdas.AssociationID = msa.AssociationTypeID
		INNER JOIN   [dbo].[MDAssociationStatus] mdast  WITH (NOLOCK)
			   ON    mdast.AssociationStatusID = msa.AssociationStatusID
		LEFT JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = msa.CreatedUserID
		LEFT JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON  cde.UserID = msa.EditUserID
				where mdast.AssociationStatusID = 2
		UNION
		SELECT     
					 msa.[MasterAssociationID]
					,CASE WHEN msa.MasterSupplierIdentificationIDRequested = @SupplierIdentificationID 
						THEN  msdled.[LegalName]  END AS [LegalName]
					,mdas.Name AS [AssociationType]
					,mdast.Name AS [AssociationStatus]
					,cdc.Email AS CreatedUser
					,convert(varchar, msa.CreatedDate,113) AS CreatedDate
					,cde.Email AS EditUser
					,convert(varchar, msa.EditDate, 113) AS EditDate
			  FROM   [dbo].[MasterSupplierAssociation] msa  WITH (NOLOCK)
		INNER JOIN   [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)
			   ON    msi.MasterSupplierIdentificationID = msa.MasterSupplierIdentificationIDRequested
		INNER JOIN   dbo.MasterSupplierDetail msdl  WITH (NOLOCK)
			   ON    msdl.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
			  AND    msi.MasterSupplierIdentificationID = @SupplierIdentificationID
		--	  AND    msi.SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
		INNER JOIN   dbo.MasterSupplierDetail msdled  WITH (NOLOCK)
			   ON    msdled.MasterSupplierIdentificationID = msa.MasterSupplierIdentificationIDRequestor
		INNER JOIN   [dbo].[MDAssociation] mdas  WITH (NOLOCK)
			   ON    mdas.AssociationID = msa.AssociationTypeID
		INNER JOIN   [dbo].[MDAssociationStatus] mdast  WITH (NOLOCK)
			   ON    mdast.AssociationStatusID = msa.AssociationStatusID
		LEFT JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = msa.CreatedUserID
		LEFT JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON  cde.UserID = msa.EditUserID
WHERE MDAST.AssociationStatusID = 2
	-- Pivot Data --

		SELECT   
		  [MasterAssociationID], TempPivot.Property, TempPivot.Value 
		  INTO #MasterAssociationPvt
		FROM   
		  (SELECT   [MasterAssociationID],
					CONVERT(SQL_VARIANT,[LegalName]) AS [Associate supplier name],
					CONVERT(SQL_VARIANT,[AssociationType]) AS [What is the association?],
					CONVERT(SQL_VARIANT,[AssociationStatus]) AS [Association status],
					CONVERT(SQL_VARIANT,CreatedUser) AS [Created by],
					CONVERT(SQL_VARIANT,CreatedDate) AS [Created date],
					CONVERT(SQL_VARIANT,EditUser) AS [Edit by],
					CONVERT(SQL_VARIANT,EditDate) AS [Edit date]
		   FROM #MasterAssociation) Person
		  UNPIVOT (Value For Property In (
					[Associate supplier name],
					[What is the association?],
					[Association status],
					[Created by] ,
					[Created date] ,
					[Edit by] ,
					[Edit date]
					)) AS TempPivot;

			-- Create Commont Table expression to format data to fit report --
		WITH CTE AS
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY [MasterAssociationID], C ORDER BY SR) AS R,
					  DENSE_RANK() OVER (ORDER BY [MasterAssociationID]) AS B,
					  [MasterAssociationID],
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY SR) AS C,
							 SR,
							 [MasterAssociationID],
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER()  OVER (PARTITION BY [MasterAssociationID] ORDER BY (SELECT 0)) AS SR,
										  [MasterAssociationID],
										  Property,
										  Value
								   FROM
										  #MasterAssociationPvt
							 ) AS A
			   ) AS B
		), CTEWITHBLANKS AS (
			SELECT 
						CTE1.[MasterAssociationID],
						CTE1.B,
						CTE1.R,
						CTE1.Property AS Col1Property,
						CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			LEFT JOIN   CTE AS CTE2
						ON     CTE2.C = 2
						AND    CTE2.R =  CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE1.C = 1
			UNION
				SELECT 
						CTE2.[MasterAssociationID],
						 CTE2.B,
						 CTE2.R,
						 CTE1.Property AS Col1Property,
						 CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			RIGHT JOIN   CTE AS CTE2
						ON     CTE1.C = 1
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE2.C = 2
			UNION
			SELECT DISTINCT CTE.[MasterAssociationID],
							CTE.B,
							100 AS R,
							'',
							'',
							'',
							'',
							''
			FROM			CTE
		),CTEBankAccType AS 
		(
			SELECT   mass.[MasterAssociationID], 
					'ASSOCIATION  ' + CAST(CTEWITHBLANKS.B AS varchar)  AS AssociateType,
					'' AS Col2,
					 '' AS Col3,
					 '' AS Col4, 
					 '' AS Col5, 
					 '' AS Col6, 
					 '' AS Col7 
		   FROM #MasterAssociation mass 
	 INNER JOIN CTEWITHBLANKS 
			ON mass.[MasterAssociationID] = CTEWITHBLANKS.[MasterAssociationID]
		),
		FinalCTE AS (
		SELECT DISTINCT
					CTEBankAccType.[MasterAssociationID],
					0 AS B,
					0 AS R,
					AssociateType AS Col1Property,
					Col2 AS Ba,
					Col3 AS Col1Val,
					Col4 AS Blank,
					Col5 AS Col2Property,
					Col6 AS Bi,
					Col7 AS Col2Val
		FROM		CTEBankAccType
		INNER JOIN CTEWITHBLANKS
				ON CTEBankAccType.[MasterAssociationID] = CTEWITHBLANKS.[MasterAssociationID]
		UNION
		SELECT	[MasterAssociationID],
				B,
				R,
				Col1Property,
				'' AS Ba,
				Col1Val,
				Blank,
				Col2Property,
				'' AS Bi,
				Col2Val
		FROM	CTEWITHBLANKS
		)
		SELECT
			Col1Property,
			Ba,
			Col1Val,
			Blank,
			Col2Property,
			Bi,
			Col2Val
		FROM	FinalCTE
		ORDER BY	[MasterAssociationID],B,R


		-- Drop temp Tables --
			IF OBJECT_ID('tempdb..#MasterAssociation') IS NOT NULL
				DROP TABLE #MasterAssociation;
			IF OBJECT_ID('tempdb..#MasterAssociationPvt') IS NOT NULL
				DROP TABLE #MasterAssociationPvt;

 --END

	SELECT * FROM MasterSupplierAssociation 
	ORDER BY EDITDATE DESC

	END



GO

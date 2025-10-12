USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierOwnershipOtherForms]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get SupplierOwnership Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierOwnershipOtherForms]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;


		IF OBJECT_ID('tempdb..#SupplierOwn') IS NOT NULL
			DROP TABLE #SupplierOwn;
		IF OBJECT_ID('tempdb..#SupplierOwnPvt') IS NOT NULL
			DROP TABLE #SupplierOwnPvt;


--testing flag

		-- Get Data --
		 SELECT     monn.MasterOwnershipNonNaturalID
					,monn.LegalName
					,CASE WHEN monn.SupplierNumber = '' THEN NULL ELSE monn.SupplierNumber END AS SupplierNumber
				   ,CASE WHEN monn.[IsActive] = 0 THEN 'InActive'  
						 WHEN monn.[IsActive] = '' THEN NULL   
						 WHEN monn.[IsActive] = 1 THEN 'Active' END AS [IsActive]
				   ,cdc.Email AS CreatedUser
				   ,convert(varchar,monn.CreatedDate,113) AS CreatedDate
				   ,cde.Email AS EditUser
				   ,convert(varchar,monn.EditDate,113) AS EditDate
				   ,CONVERT(VARCHAR(18),monn.SharesInterestPercentage)  +'%' AS SharesInterestPercentage 
			INTO #SupplierOwn
		   FROM    [dbo].[MasterOwnershipNonNatural]  monn  WITH (NOLOCK)
		INNER JOIN [dbo].LinkMasterSupplierOwnershipNonNatural  lmonn
			   ON  monn.MasterOwnershipNonNaturalID= lmonn.MasterOwnershipNonNaturalID
		INNER JOIN (SELECT
								[MasterSupplierIdentificationID]
							FROM
								[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
							WHERE
								MasterSupplierIdentificationID = @SupplierIdentificationID
								AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
						   ) msi ON msi.[MasterSupplierIdentificationID] = lmonn.MasterSupplierIdentificationID
		 INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
				ON   cdc.UserID = monn.CreatedUserID
		 INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
				ON   cde.UserID = monn.EditUserID
						where  monn.[IsActive] = 1
		


		-- Pivot Data --
		SELECT   
		  MasterOwnershipNonNaturalID, TempPivot.Property, TempPivot.Value 
		  INTO #SupplierOwnPvt
		FROM   
		  (SELECT   MasterOwnershipNonNaturalID,
					CONVERT(SQL_VARIANT,SupplierNumber) AS [CSD supplier number],
					CONVERT(SQL_VARIANT,LegalName) AS [Legal name],
					CONVERT(SQL_VARIANT,CreatedUser) AS [Created by],
					CONVERT(SQL_VARIANT,CreatedDate) AS [Created date],
					CONVERT(SQL_VARIANT,EditUser) AS [Edit by],
					CONVERT(SQL_VARIANT,EditDate) AS [Edit date]
					,CONVERT(SQL_VARIANT,SharesInterestPercentage) AS 	[Ownership %]
					,CONVERT(SQL_VARIANT,[IsActive]) AS [Ownership status]
		   FROM #SupplierOwn) Person
		  UNPIVOT (Value For Property In (
					[CSD supplier number]
					,[Legal name]
					,[Ownership %]
					,[Ownership status]
					,[Created by]
					,[Created Date]
					,[Edit by]
					,[Edit Date])) AS TempPivot;

			-- Create Commont Table expression to format data to fit report --
		WITH CTE AS
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY [MasterOwnershipNonNaturalID], C ORDER BY SR) AS R,
					  DENSE_RANK() OVER (ORDER BY [MasterOwnershipNonNaturalID]) AS B,
					  [MasterOwnershipNonNaturalID],
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY SR) AS C,
							 SR,
							 [MasterOwnershipNonNaturalID],
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER() OVER (PARTITION BY [MasterOwnershipNonNaturalID] ORDER BY (SELECT 0)) AS SR,
										  [MasterOwnershipNonNaturalID],
										  Property,
										  Value
								   FROM
										  #SupplierOwnPvt
							 ) AS A
			   ) AS B
		), CTEWITHBLANKS AS (
			SELECT 
						CTE1.[MasterOwnershipNonNaturalID],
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
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE1.C = 1
			UNION
				SELECT 
						CTE2.[MasterOwnershipNonNaturalID],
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
			SELECT DISTINCT CTE.[MasterOwnershipNonNaturalID],
							CTE.B,
							100 AS R,
							'',
							'',
							'',
							'',
							''
			FROM			CTE
		),CTEOwnType AS (
		SELECT  Sop.[MasterOwnershipNonNaturalID], 
				CASE WHEN CTEWITHBLANKS.B <= 10 THEN 'OTHER OWNERS ' + CAST(CTEWITHBLANKS.B AS varchar)  
				ELSE  'OTHER OWNERS ' + CAST(CTEWITHBLANKS.B AS varchar) END AS AddressType,
				'' AS Col2, 
				'' AS Col3, 
				'' AS Col4, 
				'' AS Col5, 
				'' AS Col6, 
				'' AS Col7 
		FROM #SupplierOwn Sop 
		INNER JOIN CTEWITHBLANKS 
		ON CTEWITHBLANKS.[MasterOwnershipNonNaturalID] = Sop.[MasterOwnershipNonNaturalID]
		),
		FinalCTE AS (
		SELECT DISTINCT
					CTEOwnType.[MasterOwnershipNonNaturalID],
					0 AS B,
					0 AS R,
					AddressType AS Col1Property,
					Col2 AS Ba,
					Col3 AS Col1Val,
					Col4 AS Blank,
					Col5 AS Col2Property,
					Col6 AS Bi,
					Col7 AS Col2Val
		FROM		CTEOwnType
		INNER JOIN CTEWITHBLANKS
				ON CTEOwnType.[MasterOwnershipNonNaturalID] = CTEWITHBLANKS.[MasterOwnershipNonNaturalID]
		UNION
		SELECT	[MasterOwnershipNonNaturalID],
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
		ORDER BY	[MasterOwnershipNonNaturalID],B,R

    END
GO

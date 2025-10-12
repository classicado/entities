USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTExecSupplierOwnership]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get SupplierIdentification Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTExecSupplierOwnership]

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


		IF OBJECT_ID('tempdb..#SupplierIdentification') IS NOT NULL
			DROP TABLE #SupplierIdentification;
		IF OBJECT_ID('tempdb..#SupplierIdentificationPvt') IS NOT NULL
			DROP TABLE #SupplierIdentificationPvt;

			--all directors for the supplier
			DECLARE @AllDirectors INT =(SELECT SUM(A.MasterOwnershipCount) FROM 
			(SELECT COUNT(DISTINCT mo.MasterOwnershipID) AS MasterOwnershipCount
			from mastersupplieridentification msi with (nolock)
			inner join LinkMasterSupplierOwnership lmso with (nolock) on lmso.MasterSupplierID = @SupplierIdentificationID
			INNER JOIN MasterOwnership mo
			on mo.MasterOwnershipID = lmso.MasterOwnershipID
			where mo.DirectorStatusID NOT IN (7,10)
			GROUP BY mo.MasterOwnershipID)A)

			--all directors for the supplier that are restricted
			SELECT distinct  mo.MasterOwnershipID
			INTO #MORestricted	
			from mastersupplieridentification msi with (nolock)
			inner join LinkMasterSupplierOwnership lmso with (nolock) on lmso.MasterSupplierID = @SupplierIdentificationID
			INNER JOIN MasterOwnership mo
			on mo.MasterOwnershipID = lmso.MasterOwnershipID
			inner join MasterSupplierFlag msf on  mo.MasterOwnershipID = msf.MasterSubsetID
			inner join  MDSubset  mdssf
			on msf.SubsetID  = 6
			inner join MDSupplierFlag mdsf
			on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
			and mdsf.SupplierFlagID = 2
			and msf.value=1
			LEFT join MDRestrictedSuppliers mdrs
			on mdrs.IdentificationNumber = mo.SAIDNumber
			where mo.DirectorStatusID NOT IN (7,10)
			GROUP BY mo.MasterOwnershipID

			DECLARE @MORestricted INT =(select COUNT(*) from #MORestricted)

			--all directors for the supplier that are not restricted
			SELECT distinct  mo.MasterOwnershipID
			INTO #MORestrictedNot	
			from mastersupplieridentification msi with (nolock)
			inner join LinkMasterSupplierOwnership lmso with (nolock) on lmso.MasterSupplierID = @SupplierIdentificationID
			INNER JOIN MasterOwnership mo
			on mo.MasterOwnershipID = lmso.MasterOwnershipID
			inner join MasterSupplierFlag msf on  mo.MasterOwnershipID = msf.MasterSubsetID
			inner join  MDSubset  mdssf
			on msf.SubsetID  = 6
			inner join MDSupplierFlag mdsf
			on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
			and mdsf.SupplierFlagID = 2
			and msf.value= 0
			LEFT join MDRestrictedSuppliers mdrs
			on mdrs.IdentificationNumber = mo.SAIDNumber
			where mo.DirectorStatusID NOT IN (7,10)
			GROUP BY mo.MasterOwnershipID

			DECLARE @MORestrictedNot INT =(select COUNT(*) from #MORestrictedNot)


			--all directors for the supplier that are gov employee
			 SELECT    distinct  mo.MasterOwnershipID
					 INTO #MOGovEmp
			from mastersupplieridentification msi with (nolock)
			inner join LinkMasterSupplierOwnership lmso with (nolock) on lmso.MasterSupplierID = @SupplierIdentificationID
			INNER JOIN MasterOwnership mo
			on mo.MasterOwnershipID = lmso.MasterOwnershipID
			inner join MasterSupplierFlag msf on  mo.MasterOwnershipID = msf.MasterSubsetID
			inner join  MDSubset  mdssf
			on msf.SubsetID  = 6
			inner join MDSupplierFlag mdsf
			on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
			and mdsf.SupplierFlagID = 1
			and msf.value=1
			LEFT join MasterGovEmployeeDepartment mged
			on mged.MasterSupplierFlagID = msf.MasterSupplierFlagID
			where mo.DirectorStatusID NOT IN (7,10)

			DECLARE @MOGovEmp INT = (select COUNT(*) from #MOGovEmp)

			--all directors for the supplier that are not  gov employee
			 SELECT    distinct  mo.MasterOwnershipID
					 INTO #MOGovEmpNot
			from mastersupplieridentification msi with (nolock)
			inner join LinkMasterSupplierOwnership lmso with (nolock) on lmso.MasterSupplierID = @SupplierIdentificationID
			INNER JOIN MasterOwnership mo
			on mo.MasterOwnershipID = lmso.MasterOwnershipID
			inner join MasterSupplierFlag msf on  mo.MasterOwnershipID = msf.MasterSubsetID
			inner join  MDSubset  mdssf
			on msf.SubsetID  = 6
			inner join MDSupplierFlag mdsf
			on mdsf.SupplierFlagID = msf.SupplierFlagTypeID
			and mdsf.SupplierFlagID = 1
			and msf.value=0
			LEFT join MasterGovEmployeeDepartment mged
			on mged.MasterSupplierFlagID = msf.MasterSupplierFlagID
			where mo.DirectorStatusID NOT IN (7,10)

			DECLARE @MOGovEmpNot INT = (select COUNT(*) from #MOGovEmpNot)



SELECT CASE WHEN @MORestricted > 0 THEN 'Yes' 
			WHEN @AllDirectors > 0 AND @AllDirectors = @MORestricted + @MORestrictedNot AND @MORestricted < 1  THEN 'No' 
			ELSE 'TBC' END AS MORestricted,
		CASE WHEN @MOGovEmp > 0 THEN 'Yes' 
			 WHEN @AllDirectors > 0 AND @AllDirectors = @MOGovEmp + @MOGovEmpNot AND @MOGovEmp < 1  THEN 'No' 
			 ELSE 'TBC' END AS MOGovEmp
		INTO #SupplierIdentification


		-- Pivot Data --
		SELECT   
			TempPivot.Property,
			TempPivot.Value 
			INTO #SupplierIdentificationPvt
		FROM   
			(SELECT
				 CONVERT(SQL_VARIANT,MORestricted) AS [Is there any director whom is restricted?]
				,CONVERT(SQL_VARIANT,MOGovEmp) AS [Is there any director who is a government employee?]
			FROM #SupplierIdentification) Person
			UNPIVOT (Value For Property In (
				[Is there any director whom is restricted?],
				[Is there any director who is a government employee?]
					)) AS TempPivot;

		-- Create Commont Table expression to format data to fit report --
		WITH CTE AS
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY C ORDER BY R) AS R,
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY R) AS C,
							 R,
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS R,
										  Property,
										  Value
								   FROM
										  #SupplierIdentificationPvt
							 ) AS A
			   ) AS B
		), FINAL AS (
		SELECT 
				0 AS C
				,0 AS R
				,'SUPPLIER DIRECTOR/MEMBERS' AS Col1Property
				,'' AS Ba
				,'' AS Col1Val
				,'' AS Blank
				,'' AS Col2Property
				,'' AS Bi
				,'' AS Col2Val

            UNION
		SELECT      CTE1.C AS C,
					CTE1.R AS R,
					CTE1.Property AS Col1Property,
					NULL AS Ba,
					CTE1.Value AS Col1Val,
					NULL AS Blank,
					CTE2.Property  AS Col2Property,
					NULL AS Bi,
					CTE2.Value  AS Col2Val
		FROM        CTE AS CTE1
		LEFT JOIN   CTE AS CTE2
					ON     CTE2.C = 2
					AND    CTE2.R = CTE1.R
		WHERE       CTE1.C = 1)
				
		SELECT	Col1Property
				,Ba
				,Col1Val
				,Blank
				,Col2Property
				,Bi
				,Col2Val
		  FROM   FINAL

		-- Drop temp Tables --
		IF OBJECT_ID('tempdb..#SupplierIdentification') IS NOT NULL
			DROP TABLE #SupplierIdentification;
		IF OBJECT_ID('tempdb..#SupplierIdentificationPvt') IS NOT NULL
			DROP TABLE #SupplierIdentificationPvt;


    END
GO

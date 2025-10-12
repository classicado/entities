USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTExecSupplierAccreditation]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTExecSupplierAccreditation]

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

		IF OBJECT_ID('tempdb..#SupplierAccr') IS NOT NULL
			DROP TABLE #SupplierAccr;
		IF OBJECT_ID('tempdb..#SupplierAccrPvt') IS NOT NULL
			DROP TABLE #SupplierAccrPvt;

		-- Get Data --

SELECT  ma.MasterAccreditationID,
				ma.AccreditationBodyID,
				mdb.Name AS [AccreditationBody],
				ma.AccreditationNumber ,
				ma.RegistrationDate,
				ma.ExpiryDate,
				ma.[Description],
				ma.StatusID,
				mds.Name as AccreditationStatus,
				cdc.Email AS CreatedUser,
				CONVERT(varchar, ma.CreatedDate,113) AS CreatedDate,
				cde.Email AS EditUser,
				CONVERT(varchar, ma.EditDate,113) AS EditDate
		INTO #SupplierAccrA
		FROM    [dbo].[MasterAccreditation] ma  WITH (NOLOCK)
		INNER JOIN  [dbo].[LinkMasterSupplierAccreditation]lmsa
				ON  ma.MasterAccreditationID = lmsa.MasterAccreditationID
		INNER JOIN   (SELECT
                        [MasterSupplierIdentificationID]
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        MasterSupplierIdentificationID = @SupplierIdentificationID
                     AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmsa.MasterSupplierIdentificationID
		INNER JOIN  [dbo].[MDAccreditationBody] mdb WITH (NOLOCK)
				ON  mdb.AccreditationBodyID = ma.AccreditationBodyID
		INNER JOIN  [dbo].[ContactDetails] cdc WITH (NOLOCK)
				ON   cdc.UserID = ma.CreatedUserID
		INNER JOIN  [dbo].[ContactDetails] cde WITH (NOLOCK)
				ON   cde.UserID = ma.EditUser
		LEFT JOIN  [dbo].[MDAccreditationStatus] mds WITH (NOLOCK)
				ON  mds.AccreditationStatusID = ma.StatusID;


					Select distinct @SupplierIdentificationID as [MasterAccreditationID],
               (Select AccreditationBody  + '; ' AS [text()]
						From #SupplierAccrA
						For XML PATH ('')) AccreditationBody
						INTO #SupplierAccr
						FROM #SupplierAccrA



	declare @SupplierAccr table ([MasterAccreditationID] varchar(100) ,AccreditationBody varchar(8000))
	insert into @SupplierAccr ([MasterAccreditationID],AccreditationBody) select [MasterAccreditationID],AccreditationBody from #SupplierAccr



		-- Pivot Data --
		SELECT   
		  [MasterAccreditationID], TempPivot.Property, TempPivot.Value 
		INTO #SupplierAccrPvt
		FROM   
		  (SELECT   [MasterAccreditationID],
					 CONVERT(SQL_VARIANT,[AccreditationBody]) AS [Accreditation Body]
		   FROM @SupplierAccr) Person
		  UNPIVOT (Value For Property In (
					[Accreditation Body]
					--[Created by],
					--[Created Date],
					--[Edit by],
					--[Edit Date]
					)) AS TempPivot;

			-- Create Commont Table expression to format data to fit report --
		WITH CTE AS   
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY [MasterAccreditationID], C ORDER BY SR) AS R,
					  DENSE_RANK() OVER (ORDER BY [MasterAccreditationID]) AS B,
					  [MasterAccreditationID],
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY SR) AS C,
							 SR,
							 [MasterAccreditationID],
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER() OVER (PARTITION BY [MasterAccreditationID] ORDER BY (SELECT 0)) AS SR,
										  [MasterAccreditationID],
										  Property,
										  Value
								   FROM
										  #SupplierAccrPvt
							 ) AS A
			   ) AS B
		), CTEWITHBLANKS AS 
		(
			SELECT 
						CTE1.MasterAccreditationID,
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
						CTE2.MasterAccreditationID,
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
		),
		CTEAddrType AS 
		(
			SELECT sadr.[MasterAccreditationID], 
			'SUPPLIER ACCREDITATIONS'  AS AddressType, 
			NULL AS Col2, 
			NULL AS Col3, 
			NULL AS Col4, 
			NULL AS Col5, 
			NULL AS Col6, 
			NULL AS Col7 
			FROM @SupplierAccr sadr 
	  INNER JOIN CTEWITHBLANKS 
			  ON sadr.[MasterAccreditationID] = CTEWITHBLANKS.[MasterAccreditationID]
		),
		FinalCTE AS 
		(
		SELECT DISTINCT
					CTEAddrType.MasterAccreditationID,
					0 AS B,
					0 AS R,
					AddressType AS Col1Property,
					Col2 AS Ba,
					Col3 AS Col1Val,
					Col4 AS Blank,
					Col5 AS Col2Property,
					Col6 AS Bi,
					Col7 AS Col2Val
		FROM		CTEAddrType
		INNER JOIN CTEWITHBLANKS
				ON CTEAddrType.MasterAccreditationID = CTEWITHBLANKS.MasterAccreditationID
		UNION
		SELECT	MasterAccreditationID,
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
		ORDER BY	MasterAccreditationID,B,R

	-- Drop temp Tables --
		IF OBJECT_ID('tempdb..#SupplierAccr') IS NOT NULL
			DROP TABLE #SupplierAccr;
		IF OBJECT_ID('tempdb..#SupplierAccrPvt') IS NOT NULL
			DROP TABLE #SupplierAccrPvt;




    END
GO

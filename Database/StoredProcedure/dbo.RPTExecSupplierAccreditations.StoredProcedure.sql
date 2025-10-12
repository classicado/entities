USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTExecSupplierAccreditations]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTExecSupplierAccreditations]

@SupplierNumber varchar (11),
@SupplierRegistrationSecurityNumber varchar(36)

AS
    BEGIN

                      SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

					IF OBJECT_ID('tempdb..#SupplierAccr') IS NOT NULL
			DROP TABLE #SupplierAccr;
			IF OBJECT_ID('tempdb..#SupplierAccrA') IS NOT NULL
			DROP TABLE #SupplierAccrA;
		IF OBJECT_ID('tempdb..#SupplierAccrPvt2') IS NOT NULL
			DROP TABLE #SupplierAccrPvt2;
				IF OBJECT_ID('tempdb..#SupplierAccrPvt') IS NOT NULL
			DROP TABLE #SupplierAccrPvt;
--DECLARE @SupplierNumber varchar (11) = 'maaa0000461'
		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;

	

		-- Get Data --
SELECT          ma.MasterAccreditationID,
                Dense_rank() over (order by ma.AccreditationBodyID) as HeaderNR,  
				ma.AccreditationBodyID,
				mdb.Name AS [AccreditationBody],
				ma.AccreditationNumber,
				ma.RegistrationDate,
				ma.ExpiryDate,
				ma.[Description],
				ma.StatusID,
				mds.Name as AccreditationStatus,
				cdc.Email AS CreatedUser,
				CONVERT(varchar, ma.CreatedDate,113) AS CreatedDate,
				cde.Email AS EditUser,
				CONVERT(varchar, ma.EditDate,113) AS EditDate
					,case when mdb.Name like '%CIDB%' then 'Verified with CIDB' when mdb.Name like '%TGCSA%'
				 then 'Verified with TGCSA' else 'Manual verification required' end as VerificationStatus
				 , MT.AssessmentDate
				 , MT.Category
				 , MT.SubCategory
				 , MT.StarGrading
				 , MT.StatusText AS TGCSAStatus
				 , mt.Url
				 , mt.VerificationDate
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
				ON  mds.AccreditationStatusID = ma.StatusID
			inner join masterTGCSA MT on MT.MasterAccreditationID = ma.MasterAccreditationID				
				where ma.ExpiryDate > getdate()


					--Select distinct 
					--@SupplierIdentificationID as [MasterAccreditationID],
					-- (Select AccreditationBody  + '; ' AS [text()]
					--	From #SupplierAccrA
					--	For XML PATH ('')) AccreditationBody,
					--		AccreditationNumber,
					--		VerificationStatus
					
					
					--	FROM #SupplierAccrA

--select * from #SupplierAccr

--select * from #SupplierAccr

	declare @SupplierAccr table ([MasterAccreditationID] varchar(100) , AccreditationBody varchar(8000), AccreditationNumber varchar(25), VerificationStatus varchar(100))
	insert into @SupplierAccr ([MasterAccreditationID], AccreditationBody, AccreditationNumber, VerificationStatus) 
	
	select [MasterAccreditationID],  AccreditationBody, AccreditationNumber, VerificationStatus  from #SupplierAccrA

	



		-- Pivot Data --
		SELECT   
		  [MasterAccreditationID],  pvt1.Property, pvt1.Value
		INTO #SupplierAccrPvt
		FROM   
		  (SELECT   [MasterAccreditationID],
					 CONVERT(SQL_VARIANT,[AccreditationBody]) AS [Accreditation Body], 
					  CONVERT(SQL_VARIANT,AccreditationNumber) AS AccreditationNumber, 
					   CONVERT(SQL_VARIANT,VerificationStatus) AS VerificationStatus 
					
		   FROM @SupplierAccr) Person
		  UNPIVOT (Value For Property In (
		           	[Accreditation Body]
				    ,AccreditationNumber,
					VerificationStatus
					--[Created Date],
					--[Edit by],
					--[Edit Date]
					)
					)pvt1

					
				;WITH CTE AS (
		(
			   SELECT  [MasterAccreditationID],
					  C,
					  ROW_NUMBER() OVER (PARTITION BY [MasterAccreditationID], C ORDER BY SR) AS R,
					  DENSE_RANK() OVER (ORDER BY [MasterAccreditationID]) AS B,
					 
					  Property,
					  Value
			   FROM
			   (
					  SELECT 
							 [MasterAccreditationID],
							 NTILE(1) OVER (ORDER BY SR) AS C,
							 SR,
							 Property,
							 Value
					  FROM
							 (
								   SELECT 
										  P.[MasterAccreditationID],
										  ROW_NUMBER() OVER (order BY [MasterAccreditationID] ) AS SR,
										  P.Property,
										  P.Value
								   FROM #SupplierAccrPvt P
										
									
							 ) AS A  WHERE A.MasterAccreditationID = MasterAccreditationID

					) AS B

		)
			 )
			 
		, CTEWITHBLANKS as (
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
	
union
				SELECT  cte2.MasterAccreditationID,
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
	
), CTEAddrType as (

			SELECT MasterAccreditationID,
			'ACCREDITATION DETAIL ' +  (cast(DENSE_RANK() OVER (ORDER BY MASTERACCREDITATIONID ) as varchar ))   AS AddressType, 
			
			NULL AS Col2, 
			NULL AS Col3, 
			NULL AS Col4, 
			NULL AS Col5, 
			NULL AS Col6, 
			NULL AS Col7 
			  FROM @SupplierAccr a
	 
		)
		,finalCTE as (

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
	union

		SELECT	MasterAccreditationID,
				B,
				R,
				Col1Property,
				'' AS Ba,
				Col1Val,
				null as Blank,
				Col2Property,
				'' AS Bi,
				Col2Val
		FROM	CTEWITHBLANKS
	

		)
		SELECT  Blank,
		MasterAccreditationID,
			Col1Property,
			Ba,
			Col1Val
			,(cast(DENSE_RANK() OVER (ORDER BY MASTERACCREDITATIONID ) as varchar ))  as rnk
		
		
		FROM	FinalCTE
		order by  MasterAccreditationID
	-- Drop temp Tables --
			IF OBJECT_ID('tempdb..#SupplierAccr') IS NOT NULL
			DROP TABLE #SupplierAccr;
			IF OBJECT_ID('tempdb..#SupplierAccrA') IS NOT NULL
			DROP TABLE #SupplierAccrA;
		IF OBJECT_ID('tempdb..#SupplierAccrPvt2') IS NOT NULL
			DROP TABLE #SupplierAccrPvt2;
				IF OBJECT_ID('tempdb..#SupplierAccrPvt') IS NOT NULL
			DROP TABLE #SupplierAccrPvt;




 END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierAddress]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTSupplierAddress]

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

		IF OBJECT_ID('tempdb..#SupplierAddr') IS NOT NULL
			DROP TABLE #SupplierAddr;
		IF OBJECT_ID('tempdb..#SupplierAddrPvt') IS NOT NULL
			DROP TABLE #SupplierAddrPvt;

		-- Get Data --

	SELECT  ma.[MasterAddressID],
				ma.[AddressTypeID],
				mdat.Name AS [AddressType],
				CASE WHEN ma.[IsPreferred] = 0 THEN 'No' 
					 WHEN ma.[IsPreferred] = '' THEN NULL 
					 WHEN ma.[IsPreferred] = 1 THEN 'Yes' END AS [IsPreferred],
				CASE WHEN ma.[AddressLine1] = ''THEN NULL 
					 ELSE ma.[AddressLine1]END AS  [AddressLine1],
				CASE WHEN ma.[AddressLine2] = '' THEN NULL 
					 ELSE ma.[AddressLine2]  END AS  [AddressLine2] ,
				mdsb.Name AS [Suburb],
				mdp.Name AS Province,
				mdm.name AS Municipality,
				mdcy.Name AS City,
				Case WHEN ma.countryid = 249 THEN RIGHT('0000'+ CAST(ma.[PostalCode] AS VARCHAR(4)),4) 
					ELSE  NULL END AS   [PostalCode] ,
				CASE WHEN ma.WARDID = 0 THEN NULL ELSE mdw.code END AS WardNumber,
				mdcry.Name AS Country,
				CASE WHEN ma.[SameAsPostal] = 1 THEN 'Yes' 
					 WHEN ma.[SameAsPostal] = 0 and ma.[AddressTypeID] = 2 THEN NULL 
					 WHEN  ma.[SameAsPostal] = 0  THEN NULL 
					 END AS [SameAsPostal],
				CASE WHEN ma.[SameAsDelivery] = 1 THEN 'Yes' 
					WHEN ma.[SameAsDelivery] = 0 and ma.[AddressTypeID] = 3 THEN NULL 
					WHEN  ma.[SameAsDelivery] = 0 THEN NULL END AS [SameAsDelivery],
				CASE WHEN ma.[SameAsPayment] = 1 THEN 'Yes' 
					WHEN ma.[SameAsPayment] = 0 and ma.[AddressTypeID] = 4 THEN NULL 
					WHEN  ma.[SameAsPayment] = 0 THEN NULL END AS [SameAsPayment],
				CASE WHEN ma.[SameAsPhysical] = 1 THEN 'Yes' 
					WHEN ma.[SameAsPhysical] = 0 and ma.[AddressTypeID] = 1 THEN NULL 
					WHEN ma.[SameAsPhysical] = 0 and ma.[AddressTypeID] = 2 THEN NULL 
					WHEN  ma.[SameAsPhysical] = 0 THEN NULL END AS [SameAsPhysical],
				CASE WHEN ma.[IsActive]= 0 THEN 'Inactive' 
					 WHEN ma.[IsActive]= '' THEN NULL
					 WHEN ma.[IsActive]= '' THEN 'Active' END AS [Status],
				cdc.Email AS CreatedUser,
				CONVERT(varchar, ma.CreatedDate,113) AS CreatedDate,
				cde.Email AS EditUser,
				CONVERT(varchar, ma.EditDate,113) AS EditDate
		INTO #SupplierAddr
		FROM    [dbo].[MasterAddress] ma  WITH (NOLOCK)
		INNER JOIN  [dbo].[LinkMasterSupplierAddress]lmsa
				ON  ma.MasterAddressID = lmsa.MasterAddressID
		INNER JOIN   (SELECT
                        [MasterSupplierIdentificationID]
                    FROM
                        [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
                    WHERE
                        MasterSupplierIdentificationID = @SupplierIdentificationID
                     AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
                   ) msi ON msi.[MasterSupplierIdentificationID] = lmsa.MasterSupplierID
		INNER JOIN  [dbo].[MDAddressType] mdat WITH (NOLOCK)
				ON  mdat.AddressTypeID = ma.AddressTypeID
		INNER JOIN  [dbo].[ContactDetails] cdc WITH (NOLOCK)
				ON   cdc.UserID = ma.CreatedUserID
		INNER JOIN  [dbo].[ContactDetails] cde WITH (NOLOCK)
				ON   cde.UserID = ma.EditUserID
		LEFT JOIN  [dbo].[MDProvince] mdp WITH (NOLOCK)
				ON  mdp.ProvinceID = ma.ProvinceID
		LEFT JOIN  [dbo].[MDMunicipality] mdm WITH (NOLOCK)
				ON  mdm.MunicipalityID = ma.MunicipalityID
		LEFT JOIN  [dbo].[MDCity] mdcy WITH (NOLOCK)
				ON  mdcy.CityID = ma.CityID
		LEFT JOIN  [dbo].[MDCountry] mdcry WITH (NOLOCK)
				ON  mdcry.CountryID = ma.CountryID
		LEFT JOIN  [dbo].[MDSuburb] mdsb WITH (NOLOCK)
				ON  mdsb.SuburbID = ma.SuburbID
		LEFT JOIN  [dbo].[MDWard] mdw WITH (NOLOCK)
				ON  mdw.WardID = ma.WardID
		WHERE ma.[IsActive] = 1;

		-- Pivot Data --
		SELECT   
		  [MasterAddressID], TempPivot.Property, TempPivot.Value 
		INTO #SupplierAddrPvt
		FROM   
		  (SELECT   [MasterAddressID],
					 CONVERT(SQL_VARIANT,[IsPreferred]) AS [Is this a preferred address?],
					 CONVERT(SQL_VARIANT,[AddressLine1]) AS [Address line 1],
					 CONVERT(SQL_VARIANT,[AddressLine2]) AS [Address line 2] ,
					 CONVERT(SQL_VARIANT,[Suburb]) AS [Suburb] ,
					 CONVERT(SQL_VARIANT,Province) AS Province ,
					 CONVERT(SQL_VARIANT,Municipality) AS Municipality,
					CONVERT(SQL_VARIANT,City) AS  City,
					CONVERT(SQL_VARIANT,PostalCode) AS [Postal code],
					CONVERT(SQL_VARIANT,WardNumber) AS [Ward Number],
					CONVERT(SQL_VARIANT,Country) AS Country ,
					CONVERT(SQL_VARIANT,[SameAsPostal]) AS [This address S/A postal] ,
					CONVERT(SQL_VARIANT,[SameAsDelivery]) AS [This address S/A delivery]  ,
					CONVERT(SQL_VARIANT,[SameAsPayment]) AS [This address S/A payment],
					--CONVERT(SQL_VARIANT,[Status]) AS[Status],
					CONVERT(SQL_VARIANT,CreatedUser) AS [Created by],
					CONVERT(SQL_VARIANT,CreatedDate) AS [Created date],
					CONVERT(SQL_VARIANT,EditUser) AS [Edit by],
					CONVERT(SQL_VARIANT,EditDate) AS [Edit date]
		   FROM #SupplierAddr) Person
		  UNPIVOT (Value For Property In (
					[Is this a preferred address?],
					[Address line 1],
					[Address line 2],
					[Suburb],
					Province,
					Municipality,
					City,
					[Postal Code],
					[Ward Number],
					Country,
					[This address S/A Postal],
					[This address S/A Delivery],
					[This address S/A Payment],
					--[Status],
					[Created by],
					[Created Date],
					[Edit by],
					[Edit Date])) AS TempPivot;

			-- Create Commont Table expression to format data to fit report --
		WITH CTE AS   
		(
			   SELECT
					  C,
					  ROW_NUMBER() OVER (PARTITION BY [MasterAddressID], C ORDER BY SR) AS R,
					  DENSE_RANK() OVER (ORDER BY [MasterAddressID]) AS B,
					  [MasterAddressID],
					  Property,
					  Value
			   FROM
			   (
					  SELECT
							 NTILE(2) OVER (ORDER BY SR) AS C,
							 SR,
							 [MasterAddressID],
							 Property,
							 Value
					  FROM
							 (
								   SELECT
										  ROW_NUMBER() OVER (PARTITION BY [MasterAddressID] ORDER BY (SELECT 0)) AS SR,
										  [MasterAddressID],
										  Property,
										  Value
								   FROM
										  #SupplierAddrPvt
							 ) AS A
			   ) AS B
		), CTEWITHBLANKS AS 
		(
			SELECT 
						CTE1.MasterAddressID,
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
						CTE2.MasterAddressID,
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
			SELECT DISTINCT CTE.MasterAddressID,
							CTE.B,
							100 AS R,
							'',
							'',
							'',
							'',
							''
			FROM			CTE
		),
		CTEAddrType AS 
		(
			SELECT sadr.[MasterAddressID], 
			'ADDRESS ' + CAST(CTEWITHBLANKS.B AS varchar)  AS AddressType, 
			'' AS Col2, 
			'' AS Col3, 
			'' AS Col4, 
			'' AS Col5, 
			'' AS Col6, 
			'' AS Col7 
			FROM #SupplierAddr sadr 
	  INNER JOIN CTEWITHBLANKS 
			  ON sadr.[MasterAddressID] = CTEWITHBLANKS.[MasterAddressID]
		),
		FinalCTE AS 
		(
		SELECT DISTINCT
					CTEAddrType.MasterAddressID,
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
				ON CTEAddrType.MasterAddressID = CTEWITHBLANKS.MasterAddressID
		UNION
		SELECT	MasterAddressID,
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
		ORDER BY	MasterAddressID,B,R

	-- Drop temp Tables --
		IF OBJECT_ID('tempdb..#SupplierAddr') IS NOT NULL
			DROP TABLE #SupplierAddr;
		IF OBJECT_ID('tempdb..#SupplierAddrPvt') IS NOT NULL
			DROP TABLE #SupplierAddrPvt;



    END
GO

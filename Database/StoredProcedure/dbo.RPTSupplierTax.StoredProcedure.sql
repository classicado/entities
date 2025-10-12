USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierTax]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE  PROCEDURE [dbo].[RPTSupplierTax]

@ShowNewTax varchar (1),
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


		IF OBJECT_ID('tempdb..#SupplierTax') IS NOT NULL
			DROP TABLE #SupplierTax;
		IF OBJECT_ID('tempdb..#SupplierTaxPvt') IS NOT NULL
			DROP TABLE #SupplierTaxPvt;
		IF OBJECT_ID('tempdb..#SupplierTaxPvt1') IS NOT NULL
			DROP TABLE #SupplierTaxPvt1;

		-- Get Data --
	SELECT      TOP 1 mt.MasterTaxID
			   ,mdtcer.Name AS  [TaxClearanceExemptionReason]
			   ,CASE WHEN mt.[IncomeTaxNumber]= '' 
					THEN NULL ELSE mt.[IncomeTaxNumber] END AS [IncomeTaxNumber]
			   ,CASE WHEN mt.[VATNumber]= '' 
					THEN NULL ELSE mt.[VATNumber] END AS [VATNumber]
			   ,CASE WHEN mt.[PAYENumber]= '' 
					THEN NULL ELSE mt.[PAYENumber] END AS [PAYENumber]
			   ,CASE WHEN mt.[IsTaxClearanceExemption]= '' 
					THEN NULL ELSE mt.[IsTaxClearanceExemption] END AS [IsTaxClearanceExemption]
			   ,CASE WHEN mt.[IsRegistered]= 0 THEN NULL  
					 WHEN mt.[IsRegistered]= '' THEN NULL  
					 WHEN mt.[IsRegistered]= 1 THEN 'Yes' END AS [IsRegistered]
			   ,CASE WHEN mt.[LastValidationDate]= '' THEN NULL 
					 WHEN mt.[LastValidationDate] ='1900-01-01 00:00:00' THEN NULL 
					 ELSE convert(varchar,mt.[LastValidationDate],113) END AS [LastValidationDate]
			   ,CASE WHEN mt.[NextValidationDate]= '' THEN NULL 
					 WHEN mt.[NextValidationDate]= '1900-01-01 00:00:00' THEN NULL
					 ELSE convert(varchar,mt.[NextValidationDate],113) END AS [NextValidationDate]
			   ,CASE WHEN mt.[TaxClearanceCertificateExpiryDate]= '' and mt.[IsRegistered] = 0 THEN NULL
					 WHEN mt.[TaxClearanceCertificateExpiryDate]= '1900-01-01' THEN NULL 
					 WHEN mt.[IsRegistered] = 0 THEN NULL  
					 WHEN mt.ValidationResponse = 'Non-compliant tax status found'  THEN NULL 
					 ELSE convert(varchar,mt.[TaxClearanceCertificateExpiryDate],113) END AS [TaxClearanceCertificateExpiryDate]
			   ,CASE WHEN mt.[TaxClearanceCertificateNumber]= '' 
					THEN NULL ELSE mt.[TaxClearanceCertificateNumber] END AS [TaxClearanceCertificateNumber]
			   ,CASE WHEN mt.[IsActive]= 0 THEN 'Inactive'
					 WHEN mt.[IsActive]= '' THEN NULL
					 WHEN mt.[IsActive]= 1 THEN 'Active' END AS [Status]
			   ,CASE WHEN mt.IsValidcertificate = 0 THEN 'No'  
					 WHEN mt.IsValidcertificate= '' THEN NULL  
					 WHEN mt.IsValidcertificate=1 THEN 'Yes' END AS IsValidcertificate
				,CASE WHEN mt.[IsRegistered] = 0 
					 THEN NULL ELSE (CASE WHEN mt.IsNewTaxPayer = 0 OR mt.IsNewTaxPayer IS NULL THEN 'No' ELSE  'Yes' END) END AS IsNewTaxPayer
			   ,CASE WHEN (															
							SELECT TOP 1 lmsn.MasterSupplierIdentificationID 
							FROM MasterNotification mn  WITH (NOLOCK)
							INNER JOIN LinkMasterSupplierNotification lmsn
							ON mn.MasterNotificationID =lmsn.MasterNotificationID
							INNER JOIN MDNotificationCategory mdnc  WITH (NOLOCK)
							ON mdnc.NotificationCategoryID = mn.NoticationCategoryID
							AND mn.NoticationCategoryID =  1
							INNER JOIN MDNotificationType mdnft  WITH (NOLOCK)
							ON  mdnft.NotificationTypeID = mn.NotificationTypeID
							AND mn.NotificationTypeID = 2
							AND lmsn.MasterSupplierIdentificationID = @SupplierIdentificationID
							AND mn.IsActive = 1
							) = @SupplierIdentificationID  THEN 'Yes' ELSE NULL END AS IsNotify  
			   ,convert(varchar(500),mt.ValidationResponse) AS [ValidationResponse]
			   ,CASE WHEN mt.TaxPinNumber is  null THEN NULL 
					 WHEN mt.TaxPinNumber ='' THEN NULL ELSE 'Yes'END AS TaxPinNumber
			   ,cdc.Email AS CreatedUser
			   ,convert(varchar,mt.CreatedDate,113) AS CreatedDate
			   ,cde.Email AS EditUser
			   ,convert(varchar,mt.EditDate,113) AS EditDate
			   ,left(convert(varchar(2000),imts.ValidationResponse),93) as OverallTaxStatus
			   ,CASE WHEN mt.[IsVATVendor]= 0 THEN 'No'
					 WHEN mt.[IsVATVendor]= '' THEN NULL
					 WHEN mt.[IsVATVendor]= 1 THEN 'Yes' END AS [IsVATVendor]
			INTO  #SupplierTax
			FROM   [dbo].[MasterTax] mt WITH (NOLOCK)
	  INNER JOIN   [dbo].[LinkMasterSupplierTax]lmst  WITH (NOLOCK)
			  ON   mt.MasterTaxID = lmst.MasterTaxID
	  INNER JOIN   (SELECT
							[MasterSupplierIdentificationID]
						FROM
							[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
						WHERE
							MasterSupplierIdentificationID = @SupplierIdentificationID
							AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
					   ) msi ON msi.[MasterSupplierIdentificationID] = lmst.MasterSupplierID
	  INNER JOIN  [dbo].[ContactDetails] cdc  WITH (NOLOCK)
			ON  cdc.UserID = mt.CreatedUserID
	  INNER JOIN  [dbo].[ContactDetails] cde  WITH (NOLOCK)
			ON  cde.UserID = mt.EditUserID
	  LEFT JOIN  [dbo].[MDTaxClearanceExemptionReason] mdtcer  WITH (NOLOCK)
			  ON   mdtcer.TaxClearanceExemptionReasonID = mt.TaxClearanceExemptionReasonID
	  LEFT JOIN  MasterTaxStatus imts WITH(NOLOCK) ON mt.IncomeTaxStatusID = imts.MasterTaxStatusID
	  LEFT JOIN  MasterTaxStatus pmts WITH(NOLOCK) ON mt.PAYEStatusID = pmts.MasterTaxStatusID
	  LEFT JOIN  MasterTaxStatus vmts WITH(NOLOCK) ON mt.VATStatusID = vmts.MasterTaxStatusID
			  ORDER BY mt.[TaxClearanceCertificateExpiryDate] DESC


		UPDATE a SET a.TaxClearanceCertificateExpiryDate = NULL 
		FROM  #SupplierTax a inner join mastertax  b on a.MasterTaxID=b.MasterTaxID  
		WHERE b.IsValidcertificate = 0;



IF @ShowNewTax = 1 
	   BEGIN
					-- Pivot Data --
					SELECT   
					  MasterTaxID, TempPivot.Property, TempPivot.Value 
					INTO #SupplierTaxPvt1
					FROM   
					  (SELECT   MasterTaxID,
								CONVERT(SQL_VARIANT,[TaxClearanceExemptionReason]) AS [Tax clearance exemption reason],
								CONVERT(SQL_VARIANT,IsValidcertificate) AS [Do you have a valid tax ?],
								CONVERT(SQL_VARIANT,[IncomeTaxNumber]) AS [Income tax number],
								CONVERT(SQL_VARIANT,[VATNumber]) AS [VAT number],
								CONVERT(SQL_VARIANT,[PAYENumber]) AS [PAYE number] ,
								CONVERT(SQL_VARIANT,[IsTaxClearanceExemption]) AS [Do you have tax clearance exemption?] ,
								CONVERT(SQL_VARIANT,[IsRegistered]) AS [Are you Registered with SARS?] ,
								CONVERT(SQL_VARIANT,[LastValidationDate]) AS  [Last validation date],
								CONVERT(SQL_VARIANT,[NextValidationDate]) AS [Next validation date],
								CONVERT(SQL_VARIANT,[TaxClearanceCertificateExpiryDate]) AS [Tax Clearance Expiry Date],
								CONVERT(SQL_VARIANT,[TaxClearanceCertificateNumber]) AS  [Tax Clearance Number],
								CONVERT(SQL_VARIANT,IsNotify) AS [Would you like to receive notifications?],
								CONVERT(SQL_VARIANT,validationresponse) AS [Overall Tax Status],
								CONVERT(SQL_VARIANT,[Status]) AS [Status],
								CONVERT(SQL_VARIANT,CreatedUser) AS [Created by],
								CONVERT(SQL_VARIANT,CreatedDate) AS [Created date],
								CONVERT(SQL_VARIANT,IsNewTaxPayer) AS [New taxpayer?],
								CONVERT(SQL_VARIANT,EditUser) AS [Edit by],
								CONVERT(SQL_VARIANT,EditDate) AS [Edit date],
								CONVERT(SQL_VARIANT,[IsVATVendor]) as [Is this supplier a VAT vendor?],
								CONVERT(SQL_VARIANT,[TaxPinNumber]) as  [Tax compliance status pin provided]
					  FROM #SupplierTax) Person
					  UNPIVOT (Value For Property In (
								[Tax Clearance Exemption Reason],
								[Income Tax Number],
								[VAT Number],
								[Is this supplier a VAT vendor?],
								[PAYE Number] ,
								[Do you have tax clearance exemption?] ,
								[Are you Registered with SARS?] ,
								[New taxpayer?],
								[Last Validation Date],
								--[Next Validation Date],
								--[Tax Clearance Expiry Date],
								[Tax Clearance Number],
								[Would you like to receive notifications?],
								[Overall Tax Status],
								[Tax compliance status pin provided],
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
				  ROW_NUMBER() OVER (PARTITION BY MasterTaxID, C ORDER BY SR) AS R,
				  DENSE_RANK() OVER (ORDER BY MasterTaxID) AS B,
				  MasterTaxID,
				  Property,
				  Value
		   FROM
		   (
				  SELECT
						 NTILE(2) OVER (ORDER BY SR) AS C,
						 SR,
						 MasterTaxID,
						 Property,
						 Value
				  FROM
						 (
							   SELECT
									  ROW_NUMBER() OVER (PARTITION BY MasterTaxID ORDER BY (SELECT 0)) AS SR,
									  MasterTaxID,
									  Property,
									  Value
							   FROM
									  #SupplierTaxPvt1
						 ) AS A
		   ) AS B
	), CTEWITHBLANKS AS (
		SELECT 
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
		SELECT DISTINCT CTE.B,
						100 AS R,
						'',
						'',
						'',
						'',
						''
		FROM			CTE
	)
	SELECT	Col1Property,
			'' AS Ba,
			Col1Val,
			Blank,
			Col2Property,
			'' AS Bi,
			Col2Val
	FROM	CTEWITHBLANKS
	ORDER BY	B,R
	   END	   
ELSE
   BEGIN
								-- Pivot Data --
								SELECT   
								  MasterTaxID, TempPivot.Property, TempPivot.Value 
								INTO #SupplierTaxPvt
								FROM   
								  (SELECT   MasterTaxID,
											CONVERT(SQL_VARIANT,[TaxClearanceExemptionReason]) AS [Tax clearance exemption reason],
											CONVERT(SQL_VARIANT,IsValidcertificate) AS [Do you have a valid tax ?],
											CONVERT(SQL_VARIANT,[IncomeTaxNumber]) AS [Income tax number],
											CONVERT(SQL_VARIANT,[VATNumber]) AS [VAT number],
											CONVERT(SQL_VARIANT,[PAYENumber]) AS [PAYE number] ,
											CONVERT(SQL_VARIANT,[IsTaxClearanceExemption]) AS [Do you have tax clearance exemption?] ,
											CONVERT(SQL_VARIANT,[IsRegistered]) AS [Are you Registered with SARS?] ,
											CONVERT(SQL_VARIANT,[LastValidationDate]) AS  [Last validation date],
											CONVERT(SQL_VARIANT,[NextValidationDate]) AS [Next validation date],
											CONVERT(SQL_VARIANT,[TaxClearanceCertificateExpiryDate]) AS [Tax Clearance Expiry Date],
											CONVERT(SQL_VARIANT,[TaxClearanceCertificateNumber]) AS  [Tax Clearance Number],
											CONVERT(SQL_VARIANT,IsNotify) AS [Would you like to receive notifications?],
											CONVERT(SQL_VARIANT,validationresponse) AS [Overall Tax Status],
											CONVERT(SQL_VARIANT,[Status]) AS [Status],
											CONVERT(SQL_VARIANT,CreatedUser) AS [Created by],
											CONVERT(SQL_VARIANT,CreatedDate) AS [Created date],
											CONVERT(SQL_VARIANT,EditUser) AS [Edit by],
											CONVERT(SQL_VARIANT,EditDate) AS [Edit date],
											CONVERT(SQL_VARIANT,[IsVATVendor]) as [Is this supplier a VAT vendor?],
											CONVERT(SQL_VARIANT,[TaxPinNumber]) as  [Tax compliance status pin provided]
								   FROM #SupplierTax) Person
								  UNPIVOT (Value For Property In (
											[Tax Clearance Exemption Reason],
											[Income Tax Number],
											[VAT Number],
											[Is this supplier a VAT vendor?],
											[PAYE Number] ,
											[Do you have tax clearance exemption?] ,
											[Are you Registered with SARS?] ,
											[Last Validation Date],
											--[Next Validation Date],
											--[Tax Clearance Expiry Date],
											[Tax Clearance Number],
											[Would you like to receive notifications?],
											[Overall Tax Status],
											[Tax compliance status pin provided],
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
				  ROW_NUMBER() OVER (PARTITION BY MasterTaxID, C ORDER BY SR) AS R,
				  DENSE_RANK() OVER (ORDER BY MasterTaxID) AS B,
				  MasterTaxID,
				  Property,
				  Value
		   FROM
		   (
				  SELECT
						 NTILE(2) OVER (ORDER BY SR) AS C,
						 SR,
						 MasterTaxID,
						 Property,
						 Value
				  FROM
						 (
							   SELECT
									  ROW_NUMBER() OVER (PARTITION BY MasterTaxID ORDER BY (SELECT 0)) AS SR,
									  MasterTaxID,
									  Property,
									  Value
							   FROM
									  #SupplierTaxPvt
						 ) AS A
		   ) AS B
	), CTEWITHBLANKS AS (
		SELECT 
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
		SELECT DISTINCT CTE.B,
						100 AS R,
						'',
						'',
						'',
						'',
						''
		FROM			CTE
	)
	SELECT	Col1Property,
			'' AS Ba,
			Col1Val,
			Blank,
			Col2Property,
			'' AS Bi,
			Col2Val
	FROM	CTEWITHBLANKS
	ORDER BY	B,R

END
	

		-- Drop temp Tables --
		IF OBJECT_ID('tempdb..#SupplierTax') IS NOT NULL
			DROP TABLE #SupplierTax;
		IF OBJECT_ID('tempdb..#SupplierTaxPvt') IS NOT NULL
			DROP TABLE #SupplierTaxPvt;

		IF OBJECT_ID('tempdb..#SupplierTaxPvt1') IS NOT NULL
			DROP TABLE #SupplierTaxPvt1;

    END
GO

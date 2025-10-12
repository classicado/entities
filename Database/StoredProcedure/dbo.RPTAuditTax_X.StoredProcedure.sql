USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditTax_X]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[RPTAuditTax_X]

 @SupplierNumber varchar (11)
,@StartDate date = NULL
,@EndDate date  = NULL
,@EffectiveDate DATETIME

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;


		-- Get Supplier Identification ID --
		DECLARE @MastersupplieridentificationID INT = (SELECT TOP 1 MasterSupplierIdentificationID 
												 FROM MasterSupplierIdentification 
												WHERE SupplierNumber = @SupplierNumber)

		DECLARE @HistoryStartDate DATETIME = (SELECT TOP 1 CreatedDate FROM MasterSupplierIdentification 
												WHERE suppliernumber = @SupplierNumber)


		-- Get Data --
	DECLARE @Tax table (
	ID  [int] IDENTITY(1,1) NOT NULL,
	Section VARCHAR(100)
	,RequestTaxID varchar(50)
	,IncomeTaxNumber varchar(50),
	VATNumber varchar(50),
	PAYENumber varchar(50),
	LastValidationDate	datetime,
	IsActive bit,
	EditDate DATETIME,
	IsValidCertificate bit,
	OverallValidationResponse VARCHAR(1000),
	Requestsupplieridentificationid int,
	StatusChange varchar(10) null,
	TaxPinNumber varchar(10) null,
	IsNewTaxPayer varchar(10) null
	)



--===Start compiling for audit


	Insert into @Tax (
	Section 
	,RequestTaxID 
	,IncomeTaxNumber ,
	VATNumber ,
	PAYENumber ,
	LastValidationDate,
	IsActive,
	EditDate ,
	IsValidCertificate ,
	OverallValidationResponse,
	Requestsupplieridentificationid,
	TaxPinNumber,
	IsNewTaxPayer
	)

	SELECT Distinct   'tax history' as Section
					,mt.RequestTaxID
					,mt.IncomeTaxNumber,mt.VATNumber,mt.PAYENumber
					,mt.LastValidationDate as LastValidationDate  --mt.LastValidationDate	
					,mt.IsActive,mt.EditDate,mt.IsValidCertificate
					,mt.ValidationResponse  AS OverallValidationResponse
					,rsi.RequestSupplierIdentificationID
					,CASE WHEN mt.TaxPinNumber is null THEN  NULL 
						  WHEN mt.TaxPinNumber ='' THEN  NULL 
						  ELSE 'Yes' END AS TaxPinNumber
				    ,CASE WHEN mt.IsNewTaxPayer is null THEN  '' 
						  WHEN mt.IsNewTaxPayer = 0 THEN  'No' 
						  ELSE 'Yes' END AS IsNewTaxPayer
	FROM RequestTax mt 
	INNER JOIN LinkRequestSupplierTax lrst  WITH(NOLOCK) ON lrst.RequestTaxID = mt.RequestTaxID
	INNER JOIN RequestSupplierIdentification rsi WITH(NOLOCK) ON rsi.RequestSupplierIdentificationID = lrst.RequestSupplierIdentificationID
	and rsi.MasterSupplierIdentificationID  = @MastersupplieridentificationID
	inner join LinkRequestSupplier lrs on rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
    inner join Request r on r.RequestID = lrs.RequestID and r.RequestStateID = 5

	UNION
	SELECT Distinct   'tax history' as Section
					,mt.masterTaxID
					,mt.IncomeTaxNumber,mt.VATNumber,mt.PAYENumber
					,mt.LastValidationDate  as LastValidationDate  --mt.LastValidationDate	
					,mt.IsActive,mt.EditDate,mt.IsValidCertificate
					,mt.ValidationResponse  AS OverallValidationResponse
					,rsi.masterSupplierIdentificationID
					,CASE WHEN mt.TaxPinNumber is null THEN  NULL 
						  WHEN mt.TaxPinNumber ='' THEN  NULL 
						  ELSE 'Yes' END AS TaxPinNumber
					,CASE WHEN mt.IsNewTaxPayer is null THEN  '' 
						  WHEN mt.IsNewTaxPayer = 0 THEN  'No' 
						  ELSE 'Yes' END AS IsNewTaxPayer
	FROM masterTax mt 
	INNER JOIN LinkmasterSupplierTax lrst  WITH(NOLOCK) ON lrst.masterTaxID = mt.masterTaxID
	INNER JOIN masterSupplierIdentification rsi WITH(NOLOCK) ON rsi.masterSupplierIdentificationID = lrst.mastersupplierid
	and rsi.MasterSupplierIdentificationID  = @MastersupplieridentificationID
	ORDER BY mt.EditDate


       update a
       set StatusChange = ( CASE WHEN a. OverallValidationResponse =b.OverallValidationResponse 
                                                     AND ISNULL(a. IncomeTaxNumber,'') =ISNULL(b.IncomeTaxNumber,'')
                                                     AND ISNULL(a.VATNumber,'') = ISNULL(b.VATNumber,'')
                                                     AND ISNULL(a. PAYENumber,'') =ISNULL(b. PAYENumber,'')
                                                     AND ISNULL(a. TaxPinNumber,'') =ISNULL(b.TaxPinNumber,'')
                                                     THEN 'No'
                                                     WHEN a.OverallValidationResponse <> b.OverallValidationResponse 
                                                     OR ISNULL(a.IncomeTaxNumber,'') <> ISNULL(b.IncomeTaxNumber,'')
                                                     OR ISNULL(a.VATNumber,'') <> ISNULL(b.VATNumber,'')
                                                     OR ISNULL(a.PAYENumber,'') <> ISNULL(b.PAYENumber,'')
                                                     OR ISNULL(a. TaxPinNumber,'') <> ISNULL(b.TaxPinNumber,'')
                                                     THEN 'Yes'
                                                  
                                                     end )

	FROM @Tax a
	inner join @Tax b
	on a.ID = b.ID + 1





		select 	ID,OverallValidationResponse,
		Case when IsValidCertificate = 1 then 'Yes' when IsValidCertificate = 0 then 'No' end as IsValidCertificate,
		convert(varchar,EditDate,113) EditDate,convert(varchar,LastValidationDate,113) LastValidationDate,StatusChange,
		IncomeTaxNumber,VATNumber,PAYENumber,TaxPinNumber,IsNewTaxPayer
		 from @Tax
		 where (StatusChange ='Yes'
		 OR StatusChange is null)
		 AND ( convert(date,LastValidationDate , 103) <= convert(date,@EffectiveDate , 103) or
		convert(date,LastValidationDate , 103) <= convert(date,@EffectiveDate , 103)
	    )
		 order by CAST(LastValidationDate AS DATETIME) DESC


END
GO

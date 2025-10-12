USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_Tax_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- exec GetBulkFileSubset_Tax_XMLV3 'MAAA0000516'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_Tax_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
   
   	     SELECT top 1
                      CASE WHEN MasterTaxSub.[IsRegistered] = 1 THEN 'true' WHEN MasterTaxSub.[IsRegistered] = 0 THEN 'false'END AS [IsRegistered]
					  ,CASE WHEN MasterTaxSub.IsVATVendor = 1 THEN 'true' WHEN MasterTaxSub.IsVATVendor = 0 THEN 'false'END AS IsVATVendor -- v2 2017-01-14
					 ,MasterTaxSub.[IncomeTaxNumber]
					 ,MasterTaxSub.[PAYENumber]
					 ,MasterTaxSub.[VATNumber]
					 ,CASE WHEN MasterTaxSub.TaxPinNumber <> '' THEN 'true' WHEN MasterTaxSub.TaxPinNumber is not null THEN 'true' ELSE 'false' END AS IsPINProvided -- v2 2017-01-14
					 ,CASE WHEN MasterTaxSub.[IsValidCertificate]= 1 THEN 'true' WHEN MasterTaxSub.[IsValidCertificate]= 0 THEN 'false' END AS [IsValidCertificate]
					 ,MasterTaxSub.[ValidationResponse]
					 --,MasterTaxSub.[TaxClearanceCertificateExpiryDate] TaxComplianceStatusExpiryDate -- v2 2017-01-14
					 ,MasterTaxSub.[LastValidationDate] AS [LastVerificationDate]
					 ,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
 					 ,'FuturePlaceHolder' [Field2] -- v2 2017-01-14
					 ,'FuturePlaceHolder' [Field3] -- v2 2017-01-14
                     ,MasterTaxSub.CreatedDate
                     ,MasterTaxSub.EditDate

                     FROM
                           [dbo].[MasterTax] mt WITH (NOLOCK)
                     INNER JOIN [dbo].[LinkMasterSupplierTax] lmt WITH (NOLOCK) 
					 ON lmt.MasterSupplierID =@MasterSupplierIdentificationID
                     AND lmt.MasterTaxID = mt.MasterTaxID
					  outer apply
											   (
													  select top 1 mt.* from LinkMasterSupplierTax lmst
													  inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
													  where lmst.MasterSupplierID= @MasterSupplierIdentificationID
													  order by mt.EditDate desc
											   ) MasterTaxSub
                    
                     FOR XML PATH('Tax'),  ELEMENTS XSINIL, TYPE  -- v2 2017-01-14

 ) as COL_XML
 
END

GO

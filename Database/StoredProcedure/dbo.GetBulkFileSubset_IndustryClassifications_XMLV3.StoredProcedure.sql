USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_IndustryClassifications_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
-- exec GetBulkFileSubset_IndustryClassifications_XMLV3 'MAAA0000490'
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_IndustryClassifications_XMLV3] (  @SupplierNumber varchar(15)  )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
   
Select (
  
  SELECT
                         mdi.Code [IndustryClassificationCode]
						 ,mi.PercentageRanking
						 ,CASE WHEN mi.CoreIndustryIndicator= 0 THEN 'false' WHEN  mi.CoreIndustryIndicator= 1 THEN 'true' END AS CoreIndustryIndicator -- v2 2017-01-14

                     FROM
                           [dbo].MasterIndustryClassification mi WITH (NOLOCK)
                     INNER JOIN [dbo].[MDIndustryClassification] mdi   WITH (NOLOCK) ON mdi.IndustryClassificationID=mi.MDIndustryClassificationID
                     
                     WHERE 
						mi.MasterSupplierIdentificationID= @MasterSupplierIdentificationID 
                     FOR XML PATH('IndustryClassification'), ROOT ('IndustryClassifications'),  ELEMENTS XSINIL, type

 ) as COL_XML
 
END

GO

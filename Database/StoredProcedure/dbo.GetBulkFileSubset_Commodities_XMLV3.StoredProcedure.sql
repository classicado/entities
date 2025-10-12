USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_Commodities_XMLV3]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- exec GetBulkFileSubset_Commodities_XMLV3 'MAAA0000490',0
 
CREATE PROCEDURE [dbo].[GetBulkFileSubset_Commodities_XMLV3] (  @SupplierNumber varchar(15) , @LightVersion bit = 1 )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
  
IF @LightVersion  = 0 
	BEGIN
	  
	Select (
		
	   (  
		  select cast([Content] as XML) as 'CommodityGroups' 
		  from PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV2  cc 
		  where  cc.MasterSupplierIdentificationID =  @MasterSupplierIdentificationID
	   ) 
			 
	 ) as COL_XML
	 
	 END
 
 ELSE 
	 BEGIN 
	 
	 select (
	   SELECT  DISTINCT   MDC.Code [CommodityCode]  
		FROM  dbo.[MasterCommodity] A WITH (NOLOCK)
		INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID  AND B.[MasterCommodityID] = A.[MasterCommodityID]
		INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
		INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
		INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID   
		FOR XML PATH(''), ROOT('CommodityItems'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
		) as COL_XML
	 END
 
END
GO

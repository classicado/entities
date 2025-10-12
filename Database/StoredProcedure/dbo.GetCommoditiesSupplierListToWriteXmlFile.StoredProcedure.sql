USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommoditiesSupplierListToWriteXmlFile]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetCommoditiesSupplierListToWriteXmlFile]
 (
  @MustWriteAllSubsets bit = 0
 ,@MustDownloadAndWriteBulkFileV3 bit = 0
 )
AS
BEGIN
	SET NOCOUNT ON;


	SET transaction isolation level read uncommitted;
	
	SELECT DISTINCT TOP 10000
			ms.MasterSupplierIdentificationID
			,ms.SupplierNumber
			,cast(1 AS Bit) as 'CommoditiesEditDate'
	FROM dbo.[MasterCommodity] A WITH (NOLOCK)
	INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
	INNER JOIN dbo.[MasterSupplierIdentification] ms WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
	LEFT JOIN SupplierCommoditiesBulkFileXMLLastWriteDates v3 on v3.MasterSupplierIdentificationID = ms.MasterSupplierIdentificationID
	WHERE 
		(v3.Commodities is null)
		OR
		(v3.Commodities < A.EditDate)	 

	 
END
GO

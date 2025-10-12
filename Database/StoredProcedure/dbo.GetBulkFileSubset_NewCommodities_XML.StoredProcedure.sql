USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetBulkFileSubset_NewCommodities_XML]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetBulkFileSubset_NewCommodities_XML] (  @SupplierNumber varchar(15) , @LightVersion bit = 1 )
AS
BEGIN

SET NOCOUNT ON;  
SET transaction isolation level read uncommitted;
 
DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = @SupplierNumber);
  
	BEGIN 

						SELECT cg.MasterCommodityGroupID as [CommodityGroupID],
								(
											SELECT
												cg.MasterCommodityID  as [CommodityGroupID]
												,SupplierCommodity.[Name] 
												,SupplierCommodity.[Description] 
												,CASE WHEN SupplierCommodity.[NationWide]= 1 THEN 'true' WHEN SupplierCommodity.[NationWide]= 0 THEN 'false' END AS [NationWide]
												,CASE WHEN SupplierCommodity.[ProvinceWide]= 1 THEN 'true' WHEN SupplierCommodity.[ProvinceWide]= 0 THEN 'false' END AS [ProvinceWide]
												,CASE WHEN SupplierCommodity.[IsActive]= 1 THEN 'true'  WHEN SupplierCommodity.[IsActive]= 0 THEN 'false' END AS [IsActive]
												,'FuturePlaceHolder' as Filed1
			     								,SupplierCommodity.CreatedDate
												,SupplierCommodity.EditDate 
											FROM MasterCommodityGroup cgx WITH (NOLOCK)
											INNER JOIN MasterCommodity SupplierCommodity WITH (NOLOCK) ON SupplierCommodity.MasterCommodityID = cg.MasterCommodityID	
											WHERE cgx.MasterCommodityGroupID = cg.MasterCommodityGroupID
											FOR XML PATH(''), ROOT('CommodityGroup'), ELEMENTS XSINIL, TYPE
								) CommodityGroup,
								(
											SELECT DISTINCT mdc.Code [CommodityCode] 
												FROM MasterCommodityGroupItem mcgi  WITH (NOLOCK)
													INNER JOIN  MasterCommodityGroup cgx WITH (NOLOCK)  ON cgx.MasterCommodityGroupID = mcgi.MasterCommodityGroupID
													INNER JOIN MasterCommodity mc_ WITH (NOLOCK) ON mc_.MasterCommodityID = cg.MasterCommodityID	
													INNER JOIN  MDCommodity mdc WITH (NOLOCK) ON mdc.CommodityID = mcgi.CommodityID
												WHERE cgx.MasterCommodityGroupID = cg.MasterCommodityGroupID 
											FOR XML PATH('CommodityCode'), ROOT('CommodityItems'), ELEMENTS XSINIL, TYPE 
								) CommodityItem,
								(

																CASE WHEN (
																			(  
																				SELECT
																						COUNT(*) 
																				FROM MasterCommodityLocation cl WITH (NOLOCK)
																				INNER JOIN MDWard mdw WITH (NOLOCK) ON cl.WardID = mdw.WardID
																				INNER JOIN MasterCommodity c WITH (NOLOCK) ON c.MasterCommodityID = cl.MasterCommodityID AND c.MasterCommodityID = SupplierCommodity.MasterCommodityID) > 0
																			)
											
																THEN
																			(
																				SELECT DISTINCT mdw.WardCode [WardCode] 
																				FROM MasterCommodityLocation cl WITH (NOLOCK)
																					INNER JOIN MDWard mdw WITH (NOLOCK) ON cl.WardID = mdw.WardID
																					INNER JOIN MasterCommodity c WITH (NOLOCK) ON c.MasterCommodityID = cl.MasterCommodityID AND c.MasterCommodityID = SupplierCommodity.MasterCommodityID			
																				FOR XML PATH('WardCode'), ROOT('CommodityLocations'), ELEMENTS XSINIL, TYPE 
																			) 
																ELSE 
																			(SELECT  NULL as [WardCode] FOR XML PATH('CommodityLocations'), TYPE, ELEMENTS XSINIL)
																END		 
								) CommodityLoc,
								(
																CASE WHEN (
																	(  
																		SELECT
																			COUNT (*)
																		FROM MasterCommodityProvince cl WITH (NOLOCK)
																		INNER JOIN MDProvince mdw WITH (NOLOCK) ON cl.ProvinceID  = mdw.ProvinceID
																		INNER JOIN MasterCommodity c WITH (NOLOCK) ON c.MasterCommodityID = cl.MasterCommodityID AND c.MasterCommodityID = SupplierCommodity.MasterCommodityID) > 0
																	)
											
															   THEN
																	(SELECT
																		DISTINCT mdw.Code [ProvinceCode] 
																  	 FROM MasterCommodityProvince cl WITH (NOLOCK)
																	 INNER JOIN MDProvince mdw WITH (NOLOCK) ON cl.ProvinceID  = mdw.ProvinceID
																	 INNER JOIN MasterCommodity c WITH (NOLOCK) ON c.MasterCommodityID = cl.MasterCommodityID AND c.MasterCommodityID = SupplierCommodity.MasterCommodityID
																	FOR XML PATH('ProvinceCode'), ROOT('CommodityProvinces'), ELEMENTS XSINIL, TYPE) 
														      ELSE 
																	(SELECT  NULL as [ProvinceCode] FOR XML PATH('CommodityProvinces'), TYPE, ELEMENTS XSINIL)
														      END
								)Province
					FROM MasterCommodityGroup cg WITH (NOLOCK)
					INNER JOIN MasterCommodity SupplierCommodity WITH (NOLOCK) ON SupplierCommodity.MasterCommodityID = cg.MasterCommodityID
					INNER JOIN LinkMasterSupplierCommodity lmsc WITH (NOLOCK) ON cg.MasterCommodityID = lmsc.MasterCommodityID
					INNER JOIN MasterSupplierIdentification ms WITH (NOLOCK) ON ms.MasterSupplierIdentificationID = lmsc.MasterSupplierIdentificationID
					JOIN MDCommoditySegment cs WITH (NOLOCK) ON cs.CommoditySegmentID = cg.SegmentID
					WHERE ms.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
					ORDER BY cs.Name			

		END
 
END
GO

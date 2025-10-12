USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV1]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 10 Nov 2015

-- Description:	exec [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV1] '', 'Daily', '1900-01-01','1900-01-01', '1', '1', '1', '1',3250,3252,'No'
-- =============================================
/*


DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = 'MAAA0000557');


	exec [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV1] 4

	*/
CREATE PROCEDURE [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV1] (  @MasterSupplierIdentificationID int  )
AS
	BEGIN

	SET NOCOUNT ON; -- Do not return rowcount
	SET transaction isolation level read uncommitted;

	DECLARE @CommoditiesLastWrittenDate DateTime = null
	select @CommoditiesLastWrittenDate =  x.EditDate  from PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV1 x with(nolock) where   x.MasterSupplierIdentificationID =   @MasterSupplierIdentificationID 
	DECLARE @WrittenToTable int = 0;
   
	IF @CommoditiesLastWrittenDate IS NULL 
		BEGIN  --We need to insert new record -- print('INSERT NEW RECORD')
	
				INSERT INTO  PreLoadedData.[dbo].MasterSupplierCommodityBulkFileXMLV1 (MasterSupplierIdentificationID,SupplierNumber, CreatedDate,EditDate,WrittenToDiskDate ,Content)
				--INSERT INTO [ReportServer$SQL2012TempDB].[dbo].MasterSupplierCommodityBulkFileXMLV1 (MasterSupplierIdentificationID,SupplierNumber, CreatedDate,EditDate ,Content)

				select   msi.MasterSupplierIdentificationID,SupplierNumber, GETDATE(), GETDATE(),0,
				cast(
				(
							SELECT * FROM 
							(
									SELECT
										SupplierCommodity.MasterCommodityID  as [CommodityGroupID]
									,SupplierCommodity.[Name] 
									,SupplierCommodity.[Description] 
									,CASE WHEN SupplierCommodity.[NationWide]= 1 THEN 'true' WHEN SupplierCommodity.[NationWide]= 0 THEN 'false' END AS [NationWide]
									,CASE WHEN SupplierCommodity.[ProvinceWide]= 1 THEN 'true' WHEN SupplierCommodity.[ProvinceWide]= 0 THEN 'false' END AS [ProvinceWide]
									,CASE WHEN SupplierCommodity.[IsActive]= 1 THEN 'true'  WHEN SupplierCommodity.[IsActive]= 0 THEN 'false' END AS [IsActive]


										--For comm group get commodity hierarchy of segm, fam, class, comm
									,(
												SELECT
                                         
                                     
														SupplierCommodityItem.[CommodityCode]
													,SupplierCommodityItem.[CommodityName]
													,SupplierCommodityItem.[ClassName]
														,SupplierCommodityItem.[ClassCode]
													,SupplierCommodityItem.[FamilyName]
														,SupplierCommodityItem.[FamilyCode]
														,SupplierCommodityItem.[SegmentName]
														,SupplierCommodityItem.[SegmentCode]
												FROM
														dbo.[MasterCommodity] A WITH (NOLOCK)
												INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.MasterSupplierIdentificationID AND B.[MasterCommodityID] = A.[MasterCommodityID]
												INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
												INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
												INNER JOIN vFTSMDCommodityXML SupplierCommodityItem  WITH (NOLOCK) ON SupplierCommodityItem.[CommodityID] = D.[CommodityID]
												INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID 
												AND MDC.IsActive=1 -- v2 2018-04-26
                                  
												WHERE
														A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
												FOR XML AUTO, ROOT('SupplierCommodityItems'), ELEMENTS XSINIL, TYPE
										)
										--For comm group get locations for group in hierarchy of prov, distr, mun, city, sub, ward
										,(
												SELECT
														SupplierCommodityLocation.[WardNumber]
													,SupplierCommodityLocation.[WardCode]
														,SupplierCommodityLocation.[SuburbName]
														,SupplierCommodityLocation.[SuburbCode]
														,SupplierCommodityLocation.[CityName]
														,SupplierCommodityLocation.[CityCode]
														,SupplierCommodityLocation.[MunicipalityName]
												,SupplierCommodityLocation.[MunicipalityCode]
														,SupplierCommodityLocation.[DistrictName]
													,SupplierCommodityLocation.[DistrictCode]
													,SupplierCommodityLocation.[ProvinceName]
												,SupplierCommodityLocation.[ProvinceCode]
												FROM
														dbo.[MasterCommodity] A WITH (NOLOCK)
												INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID  AND B.[MasterCommodityID] = A.[MasterCommodityID]
												INNER JOIN dbo.[MasterCommodityLocation] D WITH (NOLOCK) ON D.[MasterCommodityID] = A.[MasterCommodityID]
												INNER JOIN vFTSMDLocalityXML SupplierCommodityLocation WITH (NOLOCK) ON SupplierCommodityLocation.[WardID] = D.[WardID]
												WHERE A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID] AND A.[ProvinceWide] = 0
												FOR XML AUTO, ROOT('SupplierCommodityLocations'), ELEMENTS XSINIL, TYPE
										)
										-- Get the provinces if it is province wide
										,(
												SELECT SupplierCommodityProvince.[Name] [ProvinceName]
														,SupplierCommodityProvince.[Code] [ProvinceCode] 
												FROM dbo.[MDProvince] SupplierCommodityProvince WITH (NOLOCK)
												INNER JOIN dbo.[MasterCommodityProvince] mcp WITH (NOLOCK) ON mcp.[ProvinceID] = SupplierCommodityProvince.[ProvinceID]
												INNER JOIN dbo.[MasterCommodity] mc WITH (NOLOCK) ON mc.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID] AND mc.[MasterCommodityID] = mcp.[MasterCommodityID]AND mc.[ProvinceWide] = 1
												--WHERE (msi.SupplierNUmber = msi.MasterSupplierIdentificationID 
												FOR XML AUTO, ROOT('SupplierCommodityProvinces'), ELEMENTS XSINIL, TYPE
										)

										,SupplierCommodity.CreatedDate
									,SupplierCommodity.[EditDate]
									--CommGroup node
									FROM
										dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
									INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.MasterSupplierIdentificationID  AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
									FOR XML AUTO, ELEMENTS XSINIL, TYPE
							) as SupplierCommodityDetails(SupplierCommodityList) 
							FOR XML AUTO, ELEMENTS XSINIL, TYPE
  
				) 
				as varchar(max)) as [Commodities]

				from [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)  WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID

				UPDATE PreLoadedData.[dbo].MasterSupplierCommodityBulkFileXMLV1 set XMLFileSize =    DATALENGTH ([Content]) where MasterSupplierIdentificationID = @MasterSupplierIdentificationID
				SET @WrittenToTable = 1;
		END 
	ELSE
		BEGIN 
			--Check if the written file has latest date vs commodityEditDate
				DECLARE @LatestCommodityEditDate DateTime = null
				SET @LatestCommodityEditDate = ( SELECT top 1  SupplierCommodity.[EditDate] 
						FROM dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
						INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
						AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
						Order by SupplierCommodity.[EditDate] DESC 
					);


				IF (@LatestCommodityEditDate IS NOT NULL) AND (@LatestCommodityEditDate > @CommoditiesLastWrittenDate)
					BEGIN  --Update the current  -print('UPDATE FILE'); 
						UPDATE PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV1 SET EditDate = GETDATE(),WrittenToDiskDate =0, Content = 
						cast(
							(
										SELECT * FROM 
										(
												SELECT
													SupplierCommodity.MasterCommodityID  as [CommodityGroupID]
												,SupplierCommodity.[Name] 
												,SupplierCommodity.[Description] 
												,CASE WHEN SupplierCommodity.[NationWide]= 1 THEN 'true' WHEN SupplierCommodity.[NationWide]= 0 THEN 'false' END AS [NationWide]
												,CASE WHEN SupplierCommodity.[ProvinceWide]= 1 THEN 'true' WHEN SupplierCommodity.[ProvinceWide]= 0 THEN 'false' END AS [ProvinceWide]
												,CASE WHEN SupplierCommodity.[IsActive]= 1 THEN 'true'  WHEN SupplierCommodity.[IsActive]= 0 THEN 'false' END AS [IsActive]
											  
												,( --For comm group get commodity hierarchy of segm, fam, class, comm
															SELECT 
																SupplierCommodityItem.[CommodityCode]
																,SupplierCommodityItem.[CommodityName]
																,SupplierCommodityItem.[ClassName]
																,SupplierCommodityItem.[ClassCode]
																,SupplierCommodityItem.[FamilyName]
																,SupplierCommodityItem.[FamilyCode]
																,SupplierCommodityItem.[SegmentName]
																,SupplierCommodityItem.[SegmentCode]
															FROM dbo.[MasterCommodity] A WITH (NOLOCK)
																INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID AND B.[MasterCommodityID] = A.[MasterCommodityID]
																INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
																INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
																INNER JOIN vFTSMDCommodityXML SupplierCommodityItem  WITH (NOLOCK) ON SupplierCommodityItem.[CommodityID] = D.[CommodityID]
																INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID 
																AND MDC.IsActive=1 -- v2 2018-04-26 
															WHERE A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
															FOR XML AUTO, ROOT('SupplierCommodityItems'), ELEMENTS XSINIL, TYPE
													)
													--For comm group get locations for group in hierarchy of prov, distr, mun, city, sub, ward
													,(
															SELECT
																SupplierCommodityLocation.[WardNumber]
																,SupplierCommodityLocation.[WardCode]
																,SupplierCommodityLocation.[SuburbName]
																,SupplierCommodityLocation.[SuburbCode]
																,SupplierCommodityLocation.[CityName]
																,SupplierCommodityLocation.[CityCode]
																,SupplierCommodityLocation.[MunicipalityName]
																,SupplierCommodityLocation.[MunicipalityCode]
																,SupplierCommodityLocation.[DistrictName]
																,SupplierCommodityLocation.[DistrictCode]
																,SupplierCommodityLocation.[ProvinceName]
																,SupplierCommodityLocation.[ProvinceCode]
															FROM dbo.[MasterCommodity] A WITH (NOLOCK)
																INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.MasterSupplierIdentificationID = @MasterSupplierIdentificationID  AND B.[MasterCommodityID] = A.[MasterCommodityID]
																INNER JOIN dbo.[MasterCommodityLocation] D WITH (NOLOCK) ON D.[MasterCommodityID] = A.[MasterCommodityID]
																INNER JOIN vFTSMDLocalityXML SupplierCommodityLocation WITH (NOLOCK) ON SupplierCommodityLocation.[WardID] = D.[WardID]
															WHERE A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID] AND A.[ProvinceWide] = 0
															FOR XML AUTO, ROOT('SupplierCommodityLocations'), ELEMENTS XSINIL, TYPE
													)
													-- Get the provinces if it is province wide
													,(
															SELECT SupplierCommodityProvince.[Name] [ProvinceName] ,SupplierCommodityProvince.[Code] [ProvinceCode] 
															FROM dbo.[MDProvince] SupplierCommodityProvince WITH (NOLOCK)
															INNER JOIN dbo.[MasterCommodityProvince] mcp WITH (NOLOCK) ON mcp.[ProvinceID] = SupplierCommodityProvince.[ProvinceID]
															INNER JOIN dbo.[MasterCommodity] mc WITH (NOLOCK) ON mc.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID] AND mc.[MasterCommodityID] = mcp.[MasterCommodityID]AND mc.[ProvinceWide] = 1
															FOR XML AUTO, ROOT('SupplierCommodityProvinces'), ELEMENTS XSINIL, TYPE
													)

													,SupplierCommodity.CreatedDate
													,SupplierCommodity.[EditDate]
												--CommGroup node
												FROM dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
													INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID  AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
												FOR XML AUTO, ELEMENTS XSINIL, TYPE
										) as SupplierCommodityDetails(SupplierCommodityList) 
										FOR XML AUTO, ELEMENTS XSINIL, TYPE
  
							) 
							as varchar(max))  
						
							WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID 

							UPDATE PreLoadedData.[dbo].MasterSupplierCommodityBulkFileXMLV1 set XMLFileSize =    DATALENGTH ([Content]) where MasterSupplierIdentificationID = @MasterSupplierIdentificationID
							SET @WrittenToTable = 1;
					END
				  ELSE 
					BEGIN 
						--print('DO NOT UPDATE FILE');
						SET @WrittenToTable = 0;
					END    
		END
 


	select  @WrittenToTable;
END
GO

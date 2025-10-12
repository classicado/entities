USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV2]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jacob Teunissen
-- Create date: 10 Nov 2015

-- Description:	exec [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV2] '', 'Daily', '1900-01-01','1900-01-01', '1', '1', '1', '1',3250,3252,'No'
-- =============================================
/*


DECLARE @MasterSupplierIdentificationID INT;
SET @MasterSupplierIdentificationID = (SELECT [MasterSupplierIdentificationID] FROM [dbo].[MasterSupplierIdentification] WITH(NOLOCK) WHERE [SupplierNumber] = 'MAAA0000557');


	exec [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV2] 4

	*/
CREATE PROCEDURE [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV2] (  @MasterSupplierIdentificationID int  )
AS
	BEGIN

	SET NOCOUNT ON; -- Do not return rowcount
	SET transaction isolation level read uncommitted;

	DECLARE @CommoditiesLastWrittenDate DateTime = null
	select @CommoditiesLastWrittenDate =  x.EditDate  from PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV2 x with(nolock) where   x.MasterSupplierIdentificationID =   @MasterSupplierIdentificationID 
	DECLARE @WrittenToTable int = 0;
   
	IF @CommoditiesLastWrittenDate IS NULL 
		BEGIN  --We need to insert new record -- print('INSERT NEW RECORD')
	
				INSERT INTO  PreLoadedData.[dbo].MasterSupplierCommodityBulkFileXMLV2 (MasterSupplierIdentificationID,SupplierNumber, CreatedDate,EditDate,WrittenToDiskDate ,Content)
				--INSERT INTO [ReportServer$SQL2012TempDB].[dbo].MasterSupplierCommodityBulkFileXMLV2 (MasterSupplierIdentificationID,SupplierNumber, CreatedDate,EditDate ,Content)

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
                                         
                                     
															 MDC.Code [CommodityCode] -- v2 2017-01-14
														 --,SupplierCommodityItem.[CommodityName] -- v2 2017-01-14
														 --,SupplierCommodityItem.[ClassName] -- v2 2017-01-14
														 --    ,SupplierCommodityItem.[ClassCode] -- v2 2017-01-14
														 --,SupplierCommodityItem.[FamilyName] -- v2 2017-01-14
														 --    ,SupplierCommodityItem.[FamilyCode] -- v2 2017-01-14
														 --    ,SupplierCommodityItem.[SegmentName] -- v2 2017-01-14
														 --    ,SupplierCommodityItem.[SegmentCode] -- v2 2017-01-14
													  FROM
															 dbo.[MasterCommodity] A WITH (NOLOCK)
													  INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
																																									AND B.[MasterCommodityID] = A.[MasterCommodityID]
													  INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
													  INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
													  INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID -- v2 2017-01-14
													  --INNER JOIN vFTSMDCommodityXML SupplierCommodityItem  WITH (NOLOCK) ON SupplierCommodityItem.[CommodityID] = D.[CommodityID] -- v2 2017-01-14
                                  
													  WHERE
															 A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
													  FOR XML PATH(''), ROOT('CommodityItems'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
											   )
											   --For comm group get locations for group in hierarchy of prov, distr, mun, city, sub, ward
											   ,(
													  SELECT
															 --SupplierCommodityLocation.[WardNumber] -- v2 2017-01-14
														 MDW.[WardCode] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[SuburbName] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[SuburbCode] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[CityName] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[CityCode] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[MunicipalityName] -- v2 2017-01-14
													  --  ,SupplierCommodityLocation.[MunicipalityCode] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[DistrictName] -- v2 2017-01-14
													  --   ,SupplierCommodityLocation.[DistrictCode] -- v2 2017-01-14
													  --   ,SupplierCommodityLocation.[ProvinceName] -- v2 2017-01-14
													  --,SupplierCommodityLocation.[ProvinceCode] -- v2 2017-01-14
													  FROM
															 dbo.[MasterCommodity] A WITH (NOLOCK)
													  INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.MasterSupplierIdentificationID = msi.[MasterSupplierIdentificationID]
																																							   AND B.[MasterCommodityID] = A.[MasterCommodityID]
							  --                        INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON 
													  ----C.[MasterCommodityGroupID] = MCG.[MasterCommodityGroupID]AND 
													  --C.[MasterCommodityID] = A.[MasterCommodityID] 
													  INNER JOIN dbo.[MasterCommodityLocation] D WITH (NOLOCK) ON D.[MasterCommodityID] = A.[MasterCommodityID]
													  INNER JOIN MDWard MDW ON MDW.WardID=D.WardID -- v2 2017-01-14
													  --INNER JOIN vFTSMDLocalityXML SupplierCommodityLocation WITH (NOLOCK) ON SupplierCommodityLocation.[WardID] = D.[WardID] -- v2 2017-01-14
													  --INNER JOIN dbo.[MDSuburb] Suburb WITH (NOLOCK) ON Suburb.[SuburbID] = Ward.[SuburbID]
													  --INNER JOIN dbo.[MDCity] City WITH (NOLOCK) ON City.[CityID] = Suburb.[CityID]
													  --INNER JOIN dbo.[MDMunicipality] Municipality WITH (NOLOCK) ON Municipality.[MunicipalityID] = City.[MunicipalityID]
													  --INNER JOIN dbo.[MDDistrict] District WITH (NOLOCK) ON District.[DistrictID] = Municipality.[DistrictID]
													  --INNER JOIN dbo.[MDProvince] Province WITH (NOLOCK) ON Province.[ProvinceID] = District.[ProvinceID]
													  WHERE 
															 A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
															 AND A.[ProvinceWide] = 0
													  FOR XML PATH(''), ROOT('CommodityLocations'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
											   )
											   -- Get the provinces if it is province wide
											   ,(
													  SELECT
															 --SupplierCommodityProvince.[Name] [ProvinceName] -- v2 2017-01-14
															 SupplierCommodityProvince.[Code] [ProvinceCode]
                                     
													  FROM
															 dbo.[MDProvince] SupplierCommodityProvince WITH (NOLOCK)
													   INNER JOIN dbo.[MasterCommodityProvince] mcp WITH (NOLOCK) ON mcp.[ProvinceID] = SupplierCommodityProvince.[ProvinceID]
													  INNER JOIN dbo.[MasterCommodity] mc WITH (NOLOCK) ON mc.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
																																			   AND mc.[MasterCommodityID] = mcp.[MasterCommodityID]
																																			   AND mc.[ProvinceWide] = 1
													  FOR XML PATH(''), ROOT('CommodityProvinces'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
											   )
											   ,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
											   ,SupplierCommodity.CreatedDate
											,SupplierCommodity.[EditDate]
										 --CommGroup node
										 FROM
											   dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
										 INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
																																			   AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
										 --INNER JOIN dbo.[MasterCommodityGroup] MCG WITH (NOLOCK) ON MCG.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
										-- WHERE
										--	   '1' = @ReturnCommodities OR @ReturnCommodities IS NULL -- Returns contacts if set 
											   FOR XML PATH('CommodityGroup'), ROOT('CommodityGroups'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
								  ) as SuppCommodityGroups(SupplierCommodityGroup) -- v2 2017-01-14
								  -- Description:      exec [dbo].[GetMasterSuppliersXMLVer2yy] '', 'Full', '1900-01-01','1900-01-01', '1', '1', '1', '1',1,2
								  --FOR XML AUTO, ELEMENTS XSINIL, TYPE -- v2 2017-01-14 
  
				) 
				as varchar(max)) as [Commodities]

				from [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)  WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID

				UPDATE PreLoadedData.[dbo].MasterSupplierCommodityBulkFileXMLV2 set XMLFileSize =    DATALENGTH ([Content]) where MasterSupplierIdentificationID = @MasterSupplierIdentificationID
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
						UPDATE PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV2 SET EditDate = GETDATE(),WrittenToDiskDate =0, Content = 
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
                                         
                                     
															 MDC.Code [CommodityCode] -- v2 2017-01-14
														 --,SupplierCommodityItem.[CommodityName] -- v2 2017-01-14
														 --,SupplierCommodityItem.[ClassName] -- v2 2017-01-14
														 --    ,SupplierCommodityItem.[ClassCode] -- v2 2017-01-14
														 --,SupplierCommodityItem.[FamilyName] -- v2 2017-01-14
														 --    ,SupplierCommodityItem.[FamilyCode] -- v2 2017-01-14
														 --    ,SupplierCommodityItem.[SegmentName] -- v2 2017-01-14
														 --    ,SupplierCommodityItem.[SegmentCode] -- v2 2017-01-14
													  FROM
															 dbo.[MasterCommodity] A WITH (NOLOCK)
													  INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID 
																																									AND B.[MasterCommodityID] = A.[MasterCommodityID]
													  INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
													  INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
													  INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID -- v2 2017-01-14
													  --INNER JOIN vFTSMDCommodityXML SupplierCommodityItem  WITH (NOLOCK) ON SupplierCommodityItem.[CommodityID] = D.[CommodityID] -- v2 2017-01-14
                                  
													  WHERE
															 A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
													  FOR XML PATH(''), ROOT('CommodityItems'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
											   )
											   --For comm group get locations for group in hierarchy of prov, distr, mun, city, sub, ward
											   ,(
													  SELECT
															 --SupplierCommodityLocation.[WardNumber] -- v2 2017-01-14
														 MDW.[WardCode] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[SuburbName] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[SuburbCode] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[CityName] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[CityCode] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[MunicipalityName] -- v2 2017-01-14
													  --  ,SupplierCommodityLocation.[MunicipalityCode] -- v2 2017-01-14
													  --       ,SupplierCommodityLocation.[DistrictName] -- v2 2017-01-14
													  --   ,SupplierCommodityLocation.[DistrictCode] -- v2 2017-01-14
													  --   ,SupplierCommodityLocation.[ProvinceName] -- v2 2017-01-14
													  --,SupplierCommodityLocation.[ProvinceCode] -- v2 2017-01-14
													  FROM
															 dbo.[MasterCommodity] A WITH (NOLOCK)
													  INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.MasterSupplierIdentificationID = @MasterSupplierIdentificationID 
																																							   AND B.[MasterCommodityID] = A.[MasterCommodityID]
							  --                        INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON 
													  ----C.[MasterCommodityGroupID] = MCG.[MasterCommodityGroupID]AND 
													  --C.[MasterCommodityID] = A.[MasterCommodityID] 
													  INNER JOIN dbo.[MasterCommodityLocation] D WITH (NOLOCK) ON D.[MasterCommodityID] = A.[MasterCommodityID]
													  INNER JOIN MDWard MDW ON MDW.WardID=D.WardID -- v2 2017-01-14
													  --INNER JOIN vFTSMDLocalityXML SupplierCommodityLocation WITH (NOLOCK) ON SupplierCommodityLocation.[WardID] = D.[WardID] -- v2 2017-01-14
													  --INNER JOIN dbo.[MDSuburb] Suburb WITH (NOLOCK) ON Suburb.[SuburbID] = Ward.[SuburbID]
													  --INNER JOIN dbo.[MDCity] City WITH (NOLOCK) ON City.[CityID] = Suburb.[CityID]
													  --INNER JOIN dbo.[MDMunicipality] Municipality WITH (NOLOCK) ON Municipality.[MunicipalityID] = City.[MunicipalityID]
													  --INNER JOIN dbo.[MDDistrict] District WITH (NOLOCK) ON District.[DistrictID] = Municipality.[DistrictID]
													  --INNER JOIN dbo.[MDProvince] Province WITH (NOLOCK) ON Province.[ProvinceID] = District.[ProvinceID]
													  WHERE 
															 A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
															 AND A.[ProvinceWide] = 0
													  FOR XML PATH(''), ROOT('CommodityLocations'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
											   )
											   -- Get the provinces if it is province wide
											   ,(
													  SELECT
															 --SupplierCommodityProvince.[Name] [ProvinceName] -- v2 2017-01-14
															 SupplierCommodityProvince.[Code] [ProvinceCode]
                                     
													  FROM
															 dbo.[MDProvince] SupplierCommodityProvince WITH (NOLOCK)
													   INNER JOIN dbo.[MasterCommodityProvince] mcp WITH (NOLOCK) ON mcp.[ProvinceID] = SupplierCommodityProvince.[ProvinceID]
													  INNER JOIN dbo.[MasterCommodity] mc WITH (NOLOCK) ON mc.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
																																			   AND mc.[MasterCommodityID] = mcp.[MasterCommodityID]
																																			   AND mc.[ProvinceWide] = 1
													  FOR XML PATH(''), ROOT('CommodityProvinces'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
											   )
											   ,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
											   ,SupplierCommodity.CreatedDate
											,SupplierCommodity.[EditDate]
										 --CommGroup node
										 FROM
											   dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
										 INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID 
																																			   AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
										 --INNER JOIN dbo.[MasterCommodityGroup] MCG WITH (NOLOCK) ON MCG.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
										-- WHERE
										--	   '1' = @ReturnCommodities OR @ReturnCommodities IS NULL -- Returns contacts if set 
											   FOR XML PATH('CommodityGroup'), ROOT('CommodityGroups'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
								  ) as SuppCommodityGroups(SupplierCommodityGroup) -- v2 2017-01-14
								  -- Description:      exec [dbo].[GetMasterSuppliersXMLVer2yy] '', 'Full', '1900-01-01','1900-01-01', '1', '1', '1', '1',1,2
								  --FOR XML AUTO, ELEMENTS XSINIL, TYPE -- v2 2017-01-14 
  
							) 
							as varchar(max))  
						
							WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID 

							UPDATE PreLoadedData.[dbo].MasterSupplierCommodityBulkFileXMLV2 set XMLFileSize =    DATALENGTH ([Content]) where MasterSupplierIdentificationID = @MasterSupplierIdentificationID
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

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV3]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[AddUpdateMasterSupplierCommodityBulkFileXMLV3] (  @MasterSupplierIdentificationID int  )
AS
	BEGIN

	SET NOCOUNT ON; -- Do not return rowcount
	SET transaction isolation level read uncommitted;

	DECLARE @CommoditiesLastWrittenDate DateTime = null
	select @CommoditiesLastWrittenDate =  x.EditDate  from PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV3 x with(nolock) where x.MasterSupplierIdentificationID =   @MasterSupplierIdentificationID 
	DECLARE @WrittenToTable int = 0;
   
	IF @CommoditiesLastWrittenDate IS NULL 
		BEGIN  --We need to insert new record -- print('INSERT NEW RECORD')
	
				INSERT INTO  PreLoadedData.[dbo].MasterSupplierCommodityBulkFileXMLV3 (MasterSupplierIdentificationID,SupplierNumber, CreatedDate,EditDate,WrittenToDiskDate ,[ContentGroup], [ContentItem] , [ContentLocation] , [ContentProvince])
				SELECT   msi.MasterSupplierIdentificationID,SupplierNumber, GETDATE(), GETDATE(),0,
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
									,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
									,SupplierCommodity.CreatedDate
								,SupplierCommodity.[EditDate]
								--CommGroup node
								FROM dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
								INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
																																	AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
								WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
								FOR XML PATH('CommodityGroup'), ROOT('CommodityGroups'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
						) as  SuppCommodityGroups(SupplierCommodityGroup) -- v2 2023-03-23
				) 
				as varchar(max)) as [CommoditiesGroups],
				cast(
				(
					SELECT * FROM 
						(
								SELECT
										MDC.Code [CommodityCode] -- v3 2023-03-23
								FROM
										dbo.[MasterCommodity] A WITH (NOLOCK)
								INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
																																			AND B.[MasterCommodityID] = A.[MasterCommodityID]
								INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
								INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
								INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID
								WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
								FOR XML PATH('CommodityCode'), ROOT('CommodityItems'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
						) as CommodityItems(CommodityCode) -- v2 2023-03-23
				) 
				as varchar(max)) as [CommodityItems],
				cast(
						(
							SELECT * FROM 
								(
										SELECT
												WD.WardCode [WardCode] -- v2 2023-03-23
										FROM
										dbo.[MasterCommodity] A WITH (NOLOCK)
										INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
																																					AND B.[MasterCommodityID] = A.[MasterCommodityID]
										INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
										INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
										INNER JOIN dbo.[MasterCommodityLocation] L WITH (NOLOCK) ON L.MasterCommodityID  = C.MasterCommodityID
										INNER JOIN dbo.[MDWard] WD ON WD.WardID  = L.WardID
										WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
										FOR XML PATH('WardCode'), ROOT('CommodityLocations'), ELEMENTS XSINIL, TYPE -- v3 2023-03-23
								) as CommodityLocations(WardCode) -- v2 2023-03-23
						)
				as varchar(max)) as [CommodityItems],
				cast(
				(
					SELECT * FROM 
						(
								SELECT
										MP.Code [ProvinceCode] -- v2 2023-03-23
								FROM
								dbo.[MasterCommodity] A WITH (NOLOCK)
								INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = msi.[MasterSupplierIdentificationID]
																																			AND B.[MasterCommodityID] = A.[MasterCommodityID]
								INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
								INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
								INNER JOIN dbo.[MasterCommodityProvince] P WITH (NOLOCK) ON P.MasterCommodityID = C.MasterCommodityID
								INNER JOIN dbo.[MDProvince] MP ON MP.ProvinceID   = P.ProvinceID
								WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
								FOR XML PATH('ProvinceCode'), ROOT('CommodityProvinces'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
						) as CommodityProvinces(ProvinceCode) -- v2 2023-03-23
				) 
				as varchar(max)) as [Provincecodes]
				FROM [dbo].[MasterSupplierIdentification] msi WITH (NOLOCK)  WHERE MSI.MasterSupplierIdentificationID = @MasterSupplierIdentificationID
				-- Update file types
				UPDATE PreLoadedData.[dbo].MasterSupplierCommodityBulkFileXMLV3 
				SET XMLFileSize = DATALENGTH ([ContentGroup]), XMLItemFileSize = DATALENGTH ([ContentItem]), [XMLLocationFileSize] = DATALENGTH ([ContentLocation]),  [XMLProvinceFileSize] = DATALENGTH ([ContentProvince])
				WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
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

								UPDATE PreLoadedData.dbo.MasterSupplierCommodityBulkFileXMLV3 SET EditDate = GETDATE(), WrittenToDiskDate = 0, 
									   [ContentGroup] = cast(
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
																					,'FuturePlaceHolder' [Field1] -- v2 2017-01-14
																					,SupplierCommodity.CreatedDate
																				,SupplierCommodity.[EditDate]
																				--CommGroup node
																				FROM
																					dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
																				INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
																																													 AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
																				WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
																				FOR XML PATH('CommodityGroup'), ROOT('CommodityGroups'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
																		) as  SuppCommodityGroups(SupplierCommodityGroup) -- v2 2023-03-23
																) 
																as varchar(max)),
									   [ContentItem] = cast(
																(
																	SELECT * FROM 
																		(
																				SELECT
																						MDC.Code [CommodityCode] -- v3 2023-03-23
																				FROM
																						dbo.[MasterCommodity] A WITH (NOLOCK)
																				INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
																																													 AND B.[MasterCommodityID] = A.[MasterCommodityID]
																				INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
																				INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
																				INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID
																				WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
																				FOR XML PATH('CommodityCode'), ROOT('CommodityItems'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
																		) as CommodityItems(CommodityCode) -- v2 2023-03-23
																) 
																as varchar(max)),
									   [ContentLocation] = cast(
																(
																	SELECT * FROM 
																		(
																				SELECT
																						WD.WardCode [WardCode] -- v2 2023-03-23
																				FROM
																				dbo.[MasterCommodity] A WITH (NOLOCK)
																				INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
																																													 AND B.[MasterCommodityID] = A.[MasterCommodityID]
																				INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
																				INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
																				INNER JOIN dbo.[MasterCommodityLocation] L WITH (NOLOCK) ON L.MasterCommodityID  = C.MasterCommodityID
																				INNER JOIN dbo.[MDWard] WD ON WD.WardID  = L.WardID
																				WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
																				FOR XML PATH('WardCode'), ROOT('CommodityLocations'), ELEMENTS XSINIL, TYPE -- v3 2023-03-23
																		) as CommodityLocations(WardCode) -- v2 2023-03-23
																)
																as varchar(max)),
									   [ContentProvince] = cast(
																	(
																		SELECT * FROM 
																			(
																					SELECT
																							MP.Code [ProvinceCode] -- v2 2023-03-23
																					FROM
																					dbo.[MasterCommodity] A WITH (NOLOCK)
																					INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
																																																AND B.[MasterCommodityID] = A.[MasterCommodityID]
																					INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
																					INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
																					INNER JOIN dbo.[MasterCommodityProvince] P WITH (NOLOCK) ON P.MasterCommodityID = C.MasterCommodityID
																					INNER JOIN dbo.[MDProvince] MP ON MP.ProvinceID   = P.ProvinceID
																					WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
																					FOR XML PATH('ProvinceCode'), ROOT('CommodityProvinces'), ELEMENTS XSINIL, TYPE -- v2 2017-01-14
																			) as CommodityProvinces(ProvinceCode) -- v2 2023-03-23
																	) 
																	as varchar(max))
							    WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID 

								UPDATE PreLoadedData.[dbo].MasterSupplierCommodityBulkFileXMLV3
								SET XMLFileSize = DATALENGTH ([ContentGroup]), XMLItemFileSize = DATALENGTH ([ContentItem]), [XMLLocationFileSize] = DATALENGTH ([ContentLocation]),  [XMLProvinceFileSize] = DATALENGTH ([ContentProvince])
								WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID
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

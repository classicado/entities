USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommoditiesBulkFileXML]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetCommoditiesBulkFileXML]
	-- Add the parameters for the stored procedure here

@SupplierNumber nvarchar(20)

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;


	SELECT
				  SupplierCommodity.MasterCommodityID as [CommodityGroupID],
				  (
						  SELECT
								DISTINCT SupplierCommodity.MasterCommodityID  as [CommodityGroupID]
											,SupplierCommodity.[Name] 
											,SupplierCommodity.[Description] 
											,CASE WHEN SupplierCommodity.[NationWide]= 1 THEN 'true' WHEN SupplierCommodity.[NationWide]= 0 THEN 'false' END AS [NationWide]
											,CASE WHEN SupplierCommodity.[ProvinceWide]= 1 THEN 'true' WHEN SupplierCommodity.[ProvinceWide]= 0 THEN 'false' END AS [ProvinceWide]
											,CASE WHEN SupplierCommodity.[IsActive]= 1 THEN 'true'  WHEN SupplierCommodity.[IsActive]= 0 THEN 'false' END AS [IsActive]
											,'FuturePlaceHolder' as Filed1
			     							,SupplierCommodity.CreatedDate
											,SupplierCommodity.EditDate 
										FROM   dbo.[MasterCommodity] A WITH (NOLOCK)
										INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
										INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
										INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
										INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
										INNER JOIN MDCommodity MDC ON MDC.CommodityID=D.CommodityID -- v2 2017-01-14
										WHERE
												A.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]  AND MS.SupplierNumber = @SupplierNumber

										FOR XML PATH(''), ROOT('CommodityGroup'), ELEMENTS XSINIL, TYPE
								) CommodityGroup,
								(
										SELECT
											DISTINCT MDC.Code [CommodityCode] 
										FROM
												dbo.[MasterCommodity] A WITH (NOLOCK)
										INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
														INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
										INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
										INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
										INNER JOIN MDCommodity MDC ON MDC.CommodityID= D.CommodityID
										WHERE MS.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID
										FOR XML PATH('CommodityCode'), ROOT('CommodityItems'), ELEMENTS XSINIL, TYPE 
								) CommodityItem,
								(
										 CASE WHEN (
													(  
														SELECT
																COUNT(*) 
														 FROM
															dbo.[MasterCommodity] A WITH (NOLOCK)
															INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
																	INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
															INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
															INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
															INNER JOIN dbo.[MasterCommodityLocation] L WITH (NOLOCK) ON L.MasterCommodityID  = C.MasterCommodityID
															INNER JOIN dbo.[MDWard] WD ON WD.WardID  = L.WardID
														WHERE MS.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID) > 0
													)
											
											 THEN
													(
														SELECT
																DISTINCT WD.WardCode [WardCode] 
														 FROM
															dbo.[MasterCommodity] A WITH (NOLOCK)
															INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
																	INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
															INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
															INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
															INNER JOIN dbo.[MasterCommodityLocation] L WITH (NOLOCK) ON L.MasterCommodityID  = C.MasterCommodityID
															INNER JOIN dbo.[MDWard] WD ON WD.WardID  = L.WardID
														WHERE MS.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID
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
													    FROM
														dbo.[MasterCommodity] A WITH (NOLOCK)
															INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
																	INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
														INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
														INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
														INNER JOIN dbo.[MasterCommodityProvince] P WITH (NOLOCK) ON P.MasterCommodityID = C.MasterCommodityID
														INNER JOIN dbo.[MDProvince] MP ON MP.ProvinceID   = P.ProvinceID
														WHERE MS.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID) > 0
													)
											
											 THEN
													(SELECT
														DISTINCT MP.Code [ProvinceCode] -- v2 2023-03-23
													FROM
													dbo.[MasterCommodity] A WITH (NOLOCK)
														INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
																INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
													INNER JOIN dbo.[MasterCommodityGroup] C WITH (NOLOCK) ON C.[MasterCommodityID] = A.[MasterCommodityID]
													INNER JOIN dbo.[MasterCommodityGroupItem] D WITH (NOLOCK) ON D.[MasterCommodityGroupID] = C.[MasterCommodityGroupID]
													INNER JOIN dbo.[MasterCommodityProvince] P WITH (NOLOCK) ON P.MasterCommodityID = C.MasterCommodityID
													INNER JOIN dbo.[MDProvince] MP ON MP.ProvinceID   = P.ProvinceID
													WHERE MS.SupplierNumber = @SupplierNumber AND A.MasterCommodityID =  SupplierCommodity.MasterCommodityID
													FOR XML PATH('ProvinceCode'), ROOT('CommodityProvinces'), ELEMENTS XSINIL, TYPE) 
										ELSE 
													(SELECT  NULL as [ProvinceCode] FOR XML PATH('CommodityProvinces'), TYPE, ELEMENTS XSINIL)
										END
								)Province
			FROM dbo.[MasterCommodity] SupplierCommodity WITH (NOLOCK)
			INNER JOIN dbo.[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
			INNER JOIN dbo.[MasterSupplierIdentification] MS WITH  (NOLOCK) ON B.[MasterSupplierIdentificationID] = MS.[MasterSupplierIdentificationID]
			AND B.[MasterCommodityID] = SupplierCommodity.[MasterCommodityID]
			WHERE MS.SupplierNumber = @SupplierNumber
END
GO

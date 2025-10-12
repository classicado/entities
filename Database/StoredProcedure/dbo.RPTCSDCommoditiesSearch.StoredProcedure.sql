USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDCommoditiesSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[RPTCSDCommoditiesSearch]
 @Find VARCHAR(250) 

AS
	BEGIN


	SELECT	mdcs.CommoditySegmentID AS CommoditySegmentID,
			mdcs.name AS Segment, 
			mdcf.CommodityFamilyID AS CommodityFamilyID, 
			mdcf.name AS Family, 
			mdcc.CommodityClassID AS CommodityClassID, 
			mdcc.name  AS Class ,
			mdc.CommodityID AS CommodityID, 
			mdc.name AS Commodity
	 FROM	[dbo].[MDCommoditySegment] mdcs WITH (NOLOCK)
INNER JOIN [dbo].[MDCommodityFamily] mdcf WITH (NOLOCK)
		ON mdcf.SegmentID = mdcs.CommoditySegmentID
INNER JOIN [dbo].[MDCommodityClass] mdcc WITH (NOLOCK)
		ON mdcc.FamilyID = mdcf.CommodityFamilyID
INNER JOIN [dbo].[MDCommodity] mdc WITH (NOLOCK)
		ON mdc.ClassID = mdcc.CommodityClassID
	   AND mdc.name LIKE '%'+@Find+'%'
	   ORDER BY PATINDEX('%' + @Find + '%', mdc.name) ASC, LEN(mdc.name) ASC


	END
GO

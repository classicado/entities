USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityGroupItems]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- Usage exec [dbo].[GetCommodityGroupItems] 4, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityGroupItems]
    (
     @RequestCommodityGroupID INT
    ,@MasterCommodityGroupID INT
    )
AS
    BEGIN
        SET NOCOUNT ON;
	
        IF @RequestCommodityGroupID = 0 AND @MasterCommodityGroupID > 0
			BEGIN
				SELECT 
					CAST(0 AS Bigint) RequestCommodityGroupItemID,
					cgi.MasterCommodityGroupItemID,
					cgi.CommodityID,
					mdc.Code CommodityCode,
					mdc.Name CommodityName,
					mdcc.Name CommodityClassName,
					mdcc.Code CommodityClassCode,
					mdcf.Name CommodityFamilyName,
					mdcf.Code CommodityFamilyCode,
					mdcs.Name CommoditySegmentName,
					mdcs.Code CommoditySegmentCode
				FROM MasterCommodityGroupItem cgi WITH (NOLOCK)
				JOIN MDCommodity mdc WITH (NOLOCK) ON mdc.CommodityID = cgi.CommodityID
				JOIN MDCommodityClass mdcc WITH (NOLOCK) ON mdc.ClassID = mdcc.CommodityClassID
				JOIN MDCommodityFamily mdcf WITH (NOLOCK) ON mdcc.FamilyID = mdcf.CommodityFamilyID
				JOIN MDCommoditySegment mdcs WITH (NOLOCK) ON mdcf.SegmentID = mdcs.CommoditySegmentID
				WHERE cgi.MasterCommodityGroupID = @MasterCommodityGroupID
			END
		ELSE
			BEGIN
				SELECT 
					cgi.RequestCommodityGroupItemID,
					CAST(0 AS Bigint) MasterCommodityGroupItemID,
					cgi.CommodityID,
					mdc.Code CommodityCode,
					mdc.Name CommodityName,
					mdcc.Name CommodityClassName,
					mdcc.Code CommodityClassCode,
					mdcf.Name CommodityFamilyName,
					mdcf.Code CommodityFamilyCode,
					mdcs.Name CommoditySegmentName,
					mdcs.Code CommoditySegmentCode
				FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
				JOIN MDCommodity mdc WITH (NOLOCK) ON mdc.CommodityID = cgi.CommodityID
				JOIN MDCommodityClass mdcc WITH (NOLOCK) ON mdc.ClassID = mdcc.CommodityClassID
				JOIN MDCommodityFamily mdcf WITH (NOLOCK) ON mdcc.FamilyID = mdcf.CommodityFamilyID
				JOIN MDCommoditySegment mdcs WITH (NOLOCK) ON mdcf.SegmentID = mdcs.CommoditySegmentID
				WHERE cgi.RequestCommodityGroupID = @RequestCommodityGroupID
			END
    END

GO

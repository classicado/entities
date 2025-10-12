USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetCommodityGroups]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- Usage exec [dbo].[GetCommodityGroups] 4, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetCommodityGroups]
    (
     @RequestCommodityID INT
    ,@MasterCommodityID INT
	,@MasterRecordToSkip INT
    )
AS
    BEGIN
        SET NOCOUNT ON;
	
        IF @RequestCommodityID = 0 AND @MasterCommodityID > 0
			BEGIN
				SELECT 
					0 RequestCommodityGroupID,
					cg.MasterCommodityGroupID,
					cg.SegmentID,
					cs.Code SegmentCode,
					cs.Name SegmentName,
					(SELECT 
						COUNT(DISTINCT SUBSTRING(mdc.Code, 1, 4))
					FROM MasterCommodityGroupItem cgi WITH(NOLOCK)
					JOIN MDCommodity mdc WITH(NOLOCK) on mdc.CommodityID = cgi.CommodityID
					WHERE MasterCommodityGroupId = cg.MasterCommodityGroupID) FamilyCount,
					(SELECT 
						COUNT(DISTINCT SUBSTRING(mdc.code, 1, 6)) ClassCount
					FROM MasterCommodityGroupItem cgi WITH(NOLOCK)
					INNER JOIN MDCommodity mdc WITH(NOLOCK) ON mdc.CommodityID = cgi.CommodityID
					WHERE MasterCommodityGroupId = cg.MasterCommodityGroupID) ClassCount,
					(SELECT CAST(COUNT(*)AS Bigint) FROM MasterCommodityGroupItem cgi WITH (NOLOCK) WHERE cgi.MasterCommodityGroupID = cg.MasterCommodityGroupID) CommodityCount,
					CAST(1 AS BIT) CanDelete 
				FROM MasterCommodityGroup cg WITH (NOLOCK)
				JOIN MDCommoditySegment cs WITH (NOLOCK) ON cs.CommoditySegmentID = cg.SegmentID
				WHERE cg.MasterCommodityID = @MasterCommodityID AND cg.MasterCommodityGroupID <> @MasterRecordToSkip
				ORDER BY cs.Name
			END
		ELSE
			BEGIN
				SELECT 
					cg.RequestCommodityGroupID,
					0 MasterCommodityGroupID,
					cg.SegmentID,
					cs.Code SegmentCode,
					cs.Name SegmentName,
					(SELECT 
						COUNT(DISTINCT SUBSTRING(mdc.Code, 1, 4))
					FROM RequestCommodityGroupItem cgi WITH (NOLOCK)
					JOIN MDCommodity mdc WITH (NOLOCK) on mdc.CommodityID = cgi.CommodityID
					WHERE RequestCommodityGroupId = cg.RequestCommodityGroupID) FamilyCount,
					(SELECT 
						COUNT(DISTINCT SUBSTRING(mdc.code, 1, 6)) ClassCount
					FROM RequestCommodityGroupItem cgi WITH(NOLOCK)
					INNER JOIN MDCommodity mdc WITH(NOLOCK) ON mdc.CommodityID = cgi.CommodityID
					WHERE RequestCommodityGroupId = cg.RequestCommodityGroupID) ClassCount,
					(SELECT CAST(COUNT(*)AS Bigint) FROM RequestCommodityGroupItem cgi WITH (NOLOCK) WHERE cgi.RequestCommodityGroupID = cg.RequestCommodityGroupID) CommodityCount,
					CAST(1 AS BIT) CanDelete
				FROM RequestCommodityGroup cg WITH (NOLOCK)
				JOIN MDCommoditySegment cs WITH (NOLOCK) ON cs.CommoditySegmentID = cg.SegmentID
				WHERE cg.RequestCommodityID = @RequestCommodityID
				ORDER BY cs.Name
			END
    END

GO

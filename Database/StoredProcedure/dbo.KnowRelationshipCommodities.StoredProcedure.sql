USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[KnowRelationshipCommodities]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get To know the relationships between MasterData
-- =======================================================================

CREATE PROCEDURE [dbo].[KnowRelationshipCommodities]

AS
BEGIN
	SET NOCOUNT ON;


select mdcs.Code as SegmentCode,mdcs.name as Segment, mdcf.Code as FamilyCode, mdcf.name as Family, 
		mdcc.Code as ClassCode, mdcc.name  as Class ,mdc.Code as CommodityCode, mdc.name AS Commodity
from [dbo].[MDCommoditySegment] mdcs
inner join [dbo].[MDCommodityFamily] mdcf
on SUBSTRING(mdcf.code, 1, 2) = SUBSTRING(mdcs.code, 1, 2)
inner join [dbo].[MDCommodityClass] mdcc
on SUBSTRING(mdcc.code, 1, 4) = SUBSTRING(mdcf.code, 1, 4)
inner join [dbo].[MDCommodity] mdc
on SUBSTRING(mdc.code, 1, 6) = SUBSTRING(mdcc.code, 1, 6)




END

GO

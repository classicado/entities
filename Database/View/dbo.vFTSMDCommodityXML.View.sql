USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vFTSMDCommodityXML]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE VIEW [dbo].[vFTSMDCommodityXML] WITH SCHEMABINDING
AS
SELECT        dbo.MDCommodity.CommodityID, dbo.MDCommodity.Code AS CommodityCode, dbo.MDCommodity.Name AS CommodityName, dbo.MDCommodityClass.CommodityClassID, 
                         dbo.MDCommodityClass.Code AS ClassCode, dbo.MDCommodityClass.Name AS ClassName, dbo.MDCommodityFamily.CommodityFamilyID, dbo.MDCommodityFamily.Code AS FamilyCode, 
                         dbo.MDCommodityFamily.Name AS FamilyName, dbo.MDCommoditySegment.CommoditySegmentID, dbo.MDCommoditySegment.Code AS SegmentCode, dbo.MDCommoditySegment.Name AS SegmentName, 
                         dbo.MDCommodity.Name + ', ' + dbo.MDCommodityClass.Name + ', ' + dbo.MDCommodityFamily.Name + ', ' + dbo.MDCommoditySegment.Name AS CommodityFullName
FROM            dbo.MDCommoditySegment 
INNER JOIN dbo.MDCommodityFamily ON dbo.MDCommoditySegment.CommoditySegmentID = dbo.MDCommodityFamily.SegmentID 
INNER JOIN dbo.MDCommodityClass  ON dbo.MDCommodityFamily.CommodityFamilyID = dbo.MDCommodityClass.FamilyID
INNER JOIN dbo.MDCommodity ON dbo.MDCommodity.ClassID = dbo.MDCommodityClass.CommodityClassID 



GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
/****** Object:  Index [idx_vFTSMDCommodityXML_CommodityID]    Script Date: 2025-10-12 12:09:40 PM ******/
CREATE UNIQUE CLUSTERED INDEX [idx_vFTSMDCommodityXML_CommodityID] ON [dbo].[vFTSMDCommodityXML]
(
	[CommodityID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = ON, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = OFF, ALLOW_PAGE_LOCKS = OFF, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

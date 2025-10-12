USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRFQItemDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================
-- Author:		Abram Chesa Mmako
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRFQItemDetails]
(
	@RFQId UniqueIdentifier
)
AS
BEGIN
	SET NOCOUNT ON;

	select
			   b.[CommodityId]
			   ,c.[ItemCode]
			   ,c.[Description] as ItemDescription
			   ,c.[IsActive] as ItemStatus
			   ,b.[Quantity]
			   ,a.Name AS CommodityName
			   ,b.LinkRFQItemDetailId
			   ,d.Description as UnitMeasure
			   ,s.SupplierCommodity as CommoditySearchPhrase
			   ,b.RFQItemDetailUnitPrice
	from LinkRFQItemDetail b
	inner join MDCommodity a on a.CommodityID = b.CommodityId
	inner join RFQItemDetail c on c.RFQItemDetailId = b.RFQItemDetailId
	inner join MDUnitMeasure d on d.MDUnitMeasureId = b.UnitMeasureId
	inner join [dbo].[SupplierSearchRFQQueryParameters] s
	inner join RFQ r on r.RFQID = s.RFQID
	on b.CSDRFQCode = r.CSDRFQCode
	Where b.CSDRFQCode = @RFQId
END
GO

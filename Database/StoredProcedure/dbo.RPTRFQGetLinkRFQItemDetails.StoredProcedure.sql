USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTRFQGetLinkRFQItemDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================
-- Author:		Abram Chesa Mmako
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[RPTRFQGetLinkRFQItemDetails]
(
	@RFQID INT = NULL
)
AS
BEGIN
	SET NOCOUNT ON;

	select
			    c.[ItemCode]
			   ,c.[Description] as ItemDescription
			   ,b.[Quantity]
			   ,a.Name AS CommodityName
			   ,d.Description as UnitMeasure

	from LinkRFQItemDetail b
	inner join MDCommodity a on a.CommodityID = b.CommodityId
	inner join RFQItemDetail c on c.RFQItemDetailId = b.RFQItemDetailId
	inner join MDUnitMeasure d on d.MDUnitMeasureId = b.UnitMeasureId
	inner join [dbo].[SupplierSearchRFQQueryParameters] s
	inner join RFQ r on r.RFQID = s.RFQID
	on b.CSDRFQCode = r.CSDRFQCode
	Where r.RFQID = @RFQID
END
GO

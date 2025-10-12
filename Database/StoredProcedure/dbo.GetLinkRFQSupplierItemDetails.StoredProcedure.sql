USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRFQSupplierItemDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================
-- Author:		Abram Chesa Mmako
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRFQSupplierItemDetails] 
(
	@RFQId UniqueIdentifier,
	@SupplierNumber varchar(50)
)
AS
BEGIN
	SET NOCOUNT ON;

	--GEt rfq id
	declare @rfqqId int;
	select top 1 @rfqqId = RFQID from RFQ where CSDRFQCode = @RFQId;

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
			   ,COALESCE((select ItemDetailUnitPrice from LinkRFQSupplierItemDetail where RFQID = s.RFQID and SupplierNumber = @SupplierNumber and LinkRFQItemDetailId = b.LinkRFQItemDetailId ),0) as ItemDetailUnitPrice 
			   ,(select top 1 MDRFQItemDetailQuotationStatusID from LinkRFQSupplierItemDetail where RFQID = @rfqqId and (SupplierNumber = @SupplierNumber or @SupplierNumber IS NULL)) as MDRFQItemDetailQuotationStatusID
	from LinkRFQItemDetail b
	inner join MDCommodity a on a.CommodityID = b.CommodityId
	inner join RFQItemDetail c on c.RFQItemDetailId = b.RFQItemDetailId
	inner join MDUnitMeasure d on d.MDUnitMeasureId = b.UnitMeasureId
	inner join [dbo].[SupplierSearchRFQQueryParameters] s
	inner join RFQ r on r.RFQID = s.RFQID on b.CSDRFQCode = r.CSDRFQCode
	Where b.CSDRFQCode = @RFQId
END
GO

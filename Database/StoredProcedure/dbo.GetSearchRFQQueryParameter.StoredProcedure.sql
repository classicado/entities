USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSearchRFQQueryParameter]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================
-- Author:		Abram Chesa Mmako
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSearchRFQQueryParameter]
(
	@RFQId UniqueIdentifier
)
AS
BEGIN
	SET NOCOUNT ON;

	select s.SupplierCommodity,s.SelectedCommodityID, s.SelectedCommodityType 
	from  [dbo].[SupplierSearchRFQQueryParameters] s
	inner join RFQ r on r.RFQID = s.RFQID
	Where r.CSDRFQCode = @RFQId
END
GO

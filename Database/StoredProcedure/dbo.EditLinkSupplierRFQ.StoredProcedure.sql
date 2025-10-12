USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[EditLinkSupplierRFQ]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE procedure [dbo].[EditLinkSupplierRFQ]   
  @LinkSupplierRFQID numeric(18), @RespondToThisRFQ bit, @ReasonID int
  As
  Begin
	Update [LinkSupplierRFQ] set RespondToThisRFQ=@RespondToThisRFQ,
	--ReasonForNotResponding=@ReasonForNotResponding ,
	[ReasonForNoResponseID] = @ReasonID
	where LinkSupplierRFQID=@LinkSupplierRFQID

	IF @RespondToThisRFQ = 0
	BEGIN
			declare @supplierNumber varchar(50);
			declare @rfqId int;

			select top 1 @supplierNumber = SupplierNumber, @rfqId = RFQID from [LinkSupplierRFQ] where LinkSupplierRFQID=@LinkSupplierRFQID
		
			Update [LinkSupplierRFQ] 
			set MDRFQItemDetailQuotationStatusID = null
			where LinkSupplierRFQID=@LinkSupplierRFQID

			update LinkRFQSupplierItemDetail
			set MDRFQItemDetailQuotationStatusID = null,
			    ItemDetailUnitPrice = 0
			where RFQID = @rfqId
			and SupplierNumber = @supplierNumber

			delete from RFQQuotationFile
			where RFQID = @rfqId
			and SupplierNumber = @supplierNumber

	END

  End
GO

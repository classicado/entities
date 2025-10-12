USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateRFQItemDetailUnitPrice]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[UpdateRFQItemDetailUnitPrice]
(   
	@TempTable AS dbo.INTAndDecimalValuePair READONLY,
	@MDRFQQuotationStatusId int = null,
	@RFQID int,
	@SupplierNumber varchar(50),
	@UserID int
)
AS
BEGIN
	SET NOCOUNT ON;

	
	BEGIN TRANSACTION;


	IF EXISTS(SELECT TOP 1 SupplierNumber FROM [dbo].[LinkRFQSupplierItemDetail] where SupplierNumber = @SupplierNumber and RFQID = @RFQID)
	BEGIN
				--Update Unit Price
			Update u
			set ItemDetailUnitPrice = t.val,
				MDRFQItemDetailQuotationStatusID = @MDRFQQuotationStatusId,
				EditUserID = @UserID,
				EditDate = GETDATE()
			from [dbo].[LinkRFQSupplierItemDetail] u
			inner join @TempTable t on u.LinkRFQItemDetailID = t.Id
			WHERE u.RFQID = @RFQID
			and u.SupplierNumber = @SupplierNumber

				--Link Supplier item details
			INSERT INTO [dbo].[LinkRFQSupplierItemDetail] (LinkRFQItemDetailID,RFQID,SupplierNumber,ItemDetailUnitPrice, CreateDate, CreateUserID, MDRFQItemDetailQuotationStatusID)
			select temp.Id, @RFQID, @SupplierNumber, temp.val, GETDATE(), @UserID,@MDRFQQuotationStatusId from @TempTable temp
			where NOT EXISTS(select top 1 LinkRFQItemDetailID from [dbo].[LinkRFQSupplierItemDetail] where SupplierNumber = @SupplierNumber and RFQID = @RFQID and LinkRFQItemDetailID = temp.Id)

	END
	ELSE
	BEGIN
				--Link Supplier item details
			INSERT INTO [dbo].[LinkRFQSupplierItemDetail] (LinkRFQItemDetailID,RFQID,SupplierNumber,ItemDetailUnitPrice, CreateDate, CreateUserID, MDRFQItemDetailQuotationStatusID)
			select temp.Id, @RFQID, @SupplierNumber, temp.val, GETDATE(), @UserID,@MDRFQQuotationStatusId from @TempTable temp
			where NOT EXISTS(select top 1 LinkRFQItemDetailID from [dbo].[LinkRFQSupplierItemDetail] where SupplierNumber = @SupplierNumber and RFQID = @RFQID and LinkRFQItemDetailID = temp.Id)
	END

	--Update responded to this
	declare @LinksupplierRFQId numeric(18)

	select top 1 @LinksupplierRFQId = LinkSupplierRFQID from [LinkSupplierRFQ]
	where RFQID = @RFQID
	and SupplierNumber = @SupplierNumber

	EXEC [dbo].[EditLinkSupplierRFQ]  @LinksupplierRFQId, 1 , null;

	--Update Link rfq supplier quotation status
	Update LinkSupplierRFQ
	set MDRFQItemDetailQuotationStatusID = @MDRFQQuotationStatusId,
		EditDate = GETDATE(),
	    ResponseReceived = CASE	
						   WHEN @MDRFQQuotationStatusId = 2 Then 1
						   ELSE 0 END
	where RFQID = @RFQID
	and SupplierNumber = @SupplierNumber

	COMMIT TRANSACTION;
END
GO

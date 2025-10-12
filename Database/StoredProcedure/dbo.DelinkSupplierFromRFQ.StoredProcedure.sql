USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DelinkSupplierFromRFQ]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Author:		<Hlayiseka Makaringi>
-- Create date: <2022-06-02>
-- Description:	<To Delink Suppliers from RFQ with RFQ ID>
-- =============================================
CREATE PROCEDURE [dbo].[DelinkSupplierFromRFQ]

	@SupplierNumber  varchar(20),
	@RFQID int,
	@UnInvitedMotivationReason varchar(max),
	@UserID int ,
	@MotivationId int

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	Update LinkSupplierRFQ
	Set [UnInvited] = 1,
	EditDate = GetDate(),
	EditUserID = @UserID,
	MDRFQRemoveSupplierMotivationID = @MotivationId
	Where SupplierNumber = @SupplierNumber and RFQID = @RFQID

	Update [LinkRFQInvitationRecipient]
	Set [UnInvited] = 1,
	EditDate = GetDate()
	Where SupplierNumber = @SupplierNumber and RFQID = @RFQID

END
GO

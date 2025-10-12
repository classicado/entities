USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestBankAccountContact]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestBankAccountContact]
(
	@RequestContactID Int,
	@MasterContactID Int,
	@RequestBankAccountID Int,
	@ReceiveFundingPartnerOTP Bit = 0
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    IF NOT EXISTS (SELECT 1 FROM LinkRequestBankAccountContacts WHERE RequestBankAccountID = @RequestBankAccountID AND MasterContactID = @MasterContactID AND RequestContactID = @RequestContactID)
	BEGIN
		
		INSERT INTO LinkRequestBankAccountContacts
		(		
			RequestBankAccountID,
			RequestContactID,
			MasterContactID,
			ReceiveFundingPartnerOTP
		)
		VALUES
		(
			@RequestBankAccountID,
			@RequestContactID,
			@MasterContactID,
			@ReceiveFundingPartnerOTP
		)
	END
END

GO

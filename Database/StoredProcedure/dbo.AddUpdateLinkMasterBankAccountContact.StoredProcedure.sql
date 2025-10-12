USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterBankAccountContact]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterBankAccountContact]
(
	@MasterContactID Int,
	@MasterBankAccountID Int,
	@ReceiveFundingPartnerOTP Bit = 0
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    IF NOT EXISTS (SELECT 1 FROM LinkMasterBankAccountContacts WHERE MasterBankAccountID = @MasterBankAccountID AND MasterContactID = @MasterContactID)
	BEGIN
		
		INSERT INTO LinkMasterBankAccountContacts
		(		
			MasterBankAccountID,
			MasterContactID,
			ReceiveFundingPartnerOTP
		)
		VALUES
		(
			@MasterBankAccountID,
			@MasterContactID,
			@ReceiveFundingPartnerOTP
		)
	END
END

GO

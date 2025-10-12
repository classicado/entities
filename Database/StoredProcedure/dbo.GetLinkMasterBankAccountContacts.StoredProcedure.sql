USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterBankAccountContacts]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterBankAccountContacts]
(
	@MasterBankAccountID Int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    Select
		MasterBankAccountID,
		MasterContactID,
		ReceiveFundingPartnerOTP
	From
		LinkMasterBankAccountContacts
	WHERE
		MasterBankAccountID = @MasterBankAccountID
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterBankAccountPriorityVerificationByBank]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterBankAccountPriorityVerificationByBank]
(
	@MasterBankAccountID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MasterBankAccountPriorityVerification WHERE MasterBankAccountID = @MasterBankAccountID
END

GO

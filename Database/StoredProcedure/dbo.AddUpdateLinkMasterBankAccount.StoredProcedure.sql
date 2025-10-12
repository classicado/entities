USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Inserts or updates a LinkMasterBankAccount
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterBankAccount]
    @MasterBankAccountID INT
   ,@MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
	IF NOT EXISTS (SELECT 1 FROM [dbo].[LinkMasterBankAccount] WITH(NOLOCK) WHERE [MasterBankAccountID] = @MasterBankAccountID AND [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID)
		BEGIN
			INSERT  INTO [dbo].[LinkMasterBankAccount]
					([MasterSupplierIdentificationID]
					,[MasterBankAccountID])
			VALUES
					(@MasterSupplierIdentificationID
					,@MasterBankAccountID);
		END
	ELSE
		BEGIN
			UPDATE
				[dbo].[LinkMasterBankAccount]
			SET
				 [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
				,[MasterBankAccountID] = [MasterBankAccountID]
			WHERE
				MasterBankAccountID = @MasterBankAccountID AND
				[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
		END
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierBankAccount]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a LinkRequestSupplierBankAccount
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierBankAccount]
	 @RequestSupplierIdentificationID INT
    ,@RequestBankAccountID INT
AS
    BEGIN
        SET NOCOUNT ON;
		--Check to insert
        IF NOT EXISTS (SELECT
                            1
                        FROM
                            [LinkRequestSupplierBankAccount] WITH(NOLOCK)
                        WHERE
                            RequestSupplierIdentificationID = @RequestSupplierIdentificationID
                            AND RequestBankAccountID = @RequestBankAccountID )
            BEGIN

                INSERT  INTO [dbo].[LinkRequestSupplierBankAccount]
                        ([RequestSupplierIdentificationID]
                        ,[RequestBankAccountID])
                VALUES
                        (@RequestSupplierIdentificationID
                        ,@RequestBankAccountID)

            END
    END

GO

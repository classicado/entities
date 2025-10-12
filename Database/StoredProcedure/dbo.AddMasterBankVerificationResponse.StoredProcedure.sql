USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddMasterBankVerificationResponse]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date: 07/27/2016
-- Description:	Insert a bank verification resposne
-- =============================================
CREATE PROCEDURE [dbo].[AddMasterBankVerificationResponse]
    @MasterBankAccountID INT
   ,@BankVerificationResponseID INT
   ,@ResponseDate DATETIME
AS
BEGIN
    INSERT  INTO [MasterBankAccountVerificationResponse]
            ([MasterBankAccountID]
            ,[BankVerificationResponseID]
            ,[ResponseDate])
    VALUES
            (@MasterBankAccountID
            ,@BankVerificationResponseID
            ,@ResponseDate);
END
GO

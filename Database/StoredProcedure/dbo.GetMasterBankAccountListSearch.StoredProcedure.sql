USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBankAccountListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Selects a list of all MasterBankAccount for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterBankAccountListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
        [MasterBankAccountID]
        ,[BankAccountTypeID]
        ,[BankName]
        ,[BranchNumber]
        ,[BranchName]
        ,[AccountNumber]
        ,[AccountHolder]
        ,[IsPreferredAccount]
        ,[ActiveStartDate]
        ,[ActiveEndDate]
        ,[IsActive]
        ,[CreatedUserID]
        ,[CreatedDate]
        ,[EditUserID]
        ,[EditDate]
		,ISNULL([BankVerificationStatusID], 0) AS BankVerificationStatusID
		,ISNULL([BankVerificationResponseID], 0) AS BankVerificationResponseID
		,ISNULL(BankVerificationDate, CAST('1900/01/01' AS datetime)) AS BankVerificationDate
    FROM
        [dbo].[MasterBankAccount] WITH(NOLOCK)
    WHERE
        ([AccountHolder] LIKE '%' + @SearchValue + '%')
    ORDER BY
        [AccountHolder];
END

GO

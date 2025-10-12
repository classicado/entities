USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestBankAccountListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Selects a list of all RequestBankAccount for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestBankAccountListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
         [RequestBankAccountID]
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
        ,[MasterBankAccountID]

    FROM
        [dbo].[RequestBankAccount] WITH(NOLOCK)
    WHERE
        ([AccountHolder] LIKE '%' + @SearchValue + '%' )
    ORDER BY
        [AccountHolder];
END

GO

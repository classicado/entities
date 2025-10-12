USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBankAccountTypeListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Selects a list of all MDBankAccountType for the search criteria
-- Usage:		EXEC [dbo].[GetMDBankAccountTypeListSearch] ''
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBankAccountTypeListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
         [BankAccountTypeID]
        ,[Name]
        ,[Description]
        ,[Code]
        ,[IsActive]
        ,[EffectiveDate]
    FROM
        [dbo].[MDBankAccountType] WITH ( NOLOCK )
    WHERE
        ([Name] LIKE '%' + @SearchValue + '%' AND
         [IsActive] = 1 AND
         [EffectiveDate] < GETDATE())
		 AND [BankAccountTypeID] <> 6 -- International Account
    ORDER BY
        [Name];
END
GO

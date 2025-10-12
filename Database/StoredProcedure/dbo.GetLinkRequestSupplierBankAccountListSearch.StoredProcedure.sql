USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierBankAccountListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all LinkRequestSupplierBankAccount for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierBankAccountListSearch]
    @SearchValue VARCHAR(500)
AS
    BEGIN
        SET NOCOUNT ON;

        SET @SearchValue = ISNULL(@SearchValue, '')

        SELECT
            [RequestSupplierIdentificationID]
           ,[RequestBankAccountID]
        FROM
            [dbo].[LinkRequestSupplierBankAccount] WITH(NOLOCK);
    END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemVerificationListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestVerification for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemVerificationListSearch]
    @SearchValue VARCHAR(500)
AS
    BEGIN
        SET NOCOUNT ON;

        SET @SearchValue = ISNULL(@SearchValue, '');

        SELECT
            [SystemVerificationID]
           ,[Name]
        FROM
            [dbo].[SystemVerification] WITH ( NOLOCK )
        WHERE
            ([Name] LIKE '%' + @SearchValue + '%')
        ORDER BY
            [Name];
    END

GO

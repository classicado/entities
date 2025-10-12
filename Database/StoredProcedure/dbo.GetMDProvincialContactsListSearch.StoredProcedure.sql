USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDProvincialContactsListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDProvincialContacts for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDProvincialContactsListSearch]
    @SearchValue VARCHAR(500)
AS
    BEGIN
        SET NOCOUNT ON;

        SET @SearchValue = ISNULL(@SearchValue, '');

        SELECT
            PC.[ProvincialContactID]
           ,PC.[ProvinceID]
           ,PC.[Name]
           ,LOWER(PC.[Email]) [Email]
           ,PC.[TelephoneNumber]
           ,PC.[FaxNumber]
           ,PC.[CellphoneNumber]
           ,PC.[Description]
           ,PC.[EffectiveDate]
           ,PC.[IsActive]
           ,P.[Name] [ProvinceName]
        FROM
            [MDProvincialContacts] PC WITH (NOLOCK)
        INNER JOIN [dbo].[MDProvince] P ON P.[ProvinceID] = PC.[ProvinceID]
        WHERE
            PC.[IsActive] = 1
            AND (PC.[Name] LIKE '%' + @SearchValue + '%'
                 OR PC.[Email] LIKE '%' + @SearchValue + '%'
                 OR PC.[Description] LIKE '%' + @SearchValue + '%'
                 OR P.[Name] LIKE '%' + @SearchValue + '%'
                )
        ORDER BY
            P.[Name]
            ,PC.[Description]
            ,PC.[Email];
    END

GO

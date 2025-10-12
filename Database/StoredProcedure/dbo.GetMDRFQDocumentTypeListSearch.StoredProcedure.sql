USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRFQDocumentTypeListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE   PROCEDURE [dbo].[GetMDRFQDocumentTypeListSearch]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    SET @SearchValue = ISNULL(@SearchValue, '');

    SELECT
        [MDRFQDocumentTypeID]
       ,[Name]
    FROM
        [dbo].[MDRFQDocumentTypes]  WITH (NOLOCK)
    WHERE
        ([Name] Like '%' + @SearchValue + '%')
        AND [IsActive] = 1
        AND [EffectiveDate] < GETDATE()
    ORDER BY
        [MDRFQDocumentTypeID];
END
GO

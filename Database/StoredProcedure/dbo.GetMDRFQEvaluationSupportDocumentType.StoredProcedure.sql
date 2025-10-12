USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDRFQEvaluationSupportDocumentType]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Boipelo Phiri
-- Create date: 2025 - 02 -26
-- Description:	
-- =============================================
-- Create the procedure
CREATE   PROCEDURE [dbo].[GetMDRFQEvaluationSupportDocumentType]
    @SearchValue VARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    -- Ensure @SearchValue is not NULL
    SET @SearchValue = ISNULL(@SearchValue, '');

    -- Retrieve matching document types
    SELECT
        [MDRFQEvaluationSupportDocumentTypeID],
        [Name]
    FROM
        [dbo].[MDRFQEvaluationSupportDocumentTypes] WITH (NOLOCK)
    WHERE
        ([Name] LIKE '%' + @SearchValue + '%')
        AND [IsActive] = 1
        AND [EffectiveDate] < GETDATE()
    ORDER BY
        [MDRFQEvaluationSupportDocumentTypeID];
END
GO

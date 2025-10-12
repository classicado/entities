USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSupportingDocumentTypeListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetMDSupportingDocumentTypeListSearch]
	@SearchValue VARCHAR(500)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '');

	SELECT
        [SupportingDocumentTypeID]
	   ,[Name]
	FROM
        [dbo].[MDSupportingDocumentType]  WITH (NOLOCK)
	WHERE
		([Name] Like '%' + @SearchValue + '%')
		AND [IsActive] = 1
		AND [EffectiveDate] < GETDATE()
	ORDER BY
		[Name];
END
GO

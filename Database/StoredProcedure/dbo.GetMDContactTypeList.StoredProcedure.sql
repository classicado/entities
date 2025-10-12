USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDContactTypeList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all MDContactType for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDContactTypeList]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
         [ContactTypeID]
        ,[Name]
	FROM
        [dbo].[MDContactType]  WITH (NOLOCK)
	WHERE [IsActive] = 1
		AND [EffectiveDate] < GETDATE()
	ORDER BY
		[Name]
END

GO

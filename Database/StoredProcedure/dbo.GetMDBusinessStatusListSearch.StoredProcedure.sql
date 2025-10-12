USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBusinessStatusListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-13
-- Description:	Get the Business Status Data
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBusinessStatusListSearch]
	@SearchValue VARCHAR(500)
AS
    BEGIN
        SET NOCOUNT ON;

		SET @SearchValue = ISNULL(@SearchValue, '');

        SELECT
			 [BusinessStatusID]
			,[Name]
        FROM [dbo].[MDBusinessStatus]  WITH (NOLOCK)
		WHERE
			([Name] Like '%' + @SearchValue + '%')
			AND [IsActive] = 1
			AND [EffectiveDate] < GETDATE()
		ORDER BY 
			[Name];
    END



GO

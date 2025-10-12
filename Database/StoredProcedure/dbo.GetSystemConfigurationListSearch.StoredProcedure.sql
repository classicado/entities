USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemConfigurationListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all SystemConfiguration for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemConfigurationListSearch]
(
	@SearchValue Varchar(500),
	@ConfigBuild varchar(500) = null
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
		[Key],
        [Value]
        
	FROM
        SystemConfiguration sWITH(NOLOCK)
	WHERE
		(
			[Key] Like '%' + @SearchValue + '%'
		) 
		AND [ConfigBuild] = @ConfigBuild
	ORDER BY
		[Key]
END

GO

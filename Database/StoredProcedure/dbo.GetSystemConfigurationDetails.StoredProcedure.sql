USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemConfigurationDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified SystemConfiguration
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemConfigurationDetails]
(
	@Key Varchar(250),
	@ConfigBuild varchar(250) = null
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [Key],
        Value
        
	FROM
        SystemConfiguration WITH(NOLOCK)
	WHERE
		[Key] = @Key AND [ConfigBuild] = @ConfigBuild
END

GO

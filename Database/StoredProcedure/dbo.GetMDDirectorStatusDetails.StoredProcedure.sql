USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDirectorStatusDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDDirectorStatus
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDirectorStatusDetails]
	@DirectorStatusID int
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [DirectorStatusID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate]
	FROM
        [dbo].[MDDirectorStatus]  WITH (NOLOCK)
	WHERE
		[DirectorStatusID] = @DirectorStatusID
	ORDER BY [Name]
END

GO

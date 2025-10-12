USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDirectorStatusDetailForCodeOrID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Nico Hougaard
-- Create date: 16-July-2015
-- Description:	Selects the details for the specified MDDirectorStatusID OR Code
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDirectorStatusDetailForCodeOrID]
	@DirectorStatusID int,
		@Code varchar(10)
AS
BEGIN
	SET NOCOUNT ON;
	IF @DirectorStatusID > 0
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
		ELSE 
			SELECT
        [DirectorStatusID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate]
	FROM
        [dbo].[MDDirectorStatus]  WITH (NOLOCK)
	WHERE
		[Code] = @Code
	ORDER BY [Name]
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDAccreditationBodies]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all MDAccreditationBody for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDAccreditationBodies]
(
	@AccreditationBodyID INT
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @AccreditationBodyID = ISNULL(@AccreditationBodyID, 0)

	IF(@AccreditationBodyID = 0)
		SELECT
			[AccreditationBodyID],
			[Code],
			[Name],
			[Description],
			[IsVerificationNeeded],
			[ServiceURL],
			[IsActive],
			ISNULL([ParentAccreditationBodyID],0) [ParentAccreditationBodyID],
			[Selectable],
			[AccreditationNumberLabel]        
		FROM
			[MDAccreditationBody]
		WHERE [IsActive] = 1
		ORDER BY
			[Name]
	ELSE
		SELECT
			[AccreditationBodyID],
			[Code],
			[Name],
			[Description],
			[IsVerificationNeeded],
			[ServiceURL],
			[IsActive],
			ISNULL([ParentAccreditationBodyID],0) [ParentAccreditationBodyID],
			[Selectable],
			[AccreditationNumberLabel]        
		FROM
			[MDAccreditationBody]
		WHERE
			[AccreditationBodyID] = @AccreditationBodyID AND [IsActive] = 1
END
GO

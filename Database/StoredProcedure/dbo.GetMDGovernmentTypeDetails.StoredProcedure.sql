USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDGovernmentTypeDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDGovernmentType
-- =============================================
CREATE PROCEDURE [dbo].[GetMDGovernmentTypeDetails]
	@GovernmentTypeID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
		 [GovernmentTypeID]
		,[Code]
		,[Name]
		,[IsActive]
		,[EffectiveDate]
		,ISNULL([OoSIDNumber], '') AS [OoSIDNumber]
		,ISNULL([DPSAdepartmentCode], '') AS [DPSAdepartmentCode]
	FROM
        [dbo].[MDGovernmentType]  WITH (NOLOCK)
	WHERE
		[GovernmentTypeID] = @GovernmentTypeID
	ORDER BY [Name];
END
GO

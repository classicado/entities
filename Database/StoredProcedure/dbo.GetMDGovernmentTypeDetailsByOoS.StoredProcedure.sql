USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDGovernmentTypeDetailsByOoS]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDGovernmentType
-- =============================================
CREATE PROCEDURE [dbo].[GetMDGovernmentTypeDetailsByOoS]
	@OoSIDNumber Varchar(50)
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
	FROM
        [dbo].[MDGovernmentType]  WITH (NOLOCK)
	WHERE
		ISNULL([OoSIDNumber], '') = @OoSIDNumber
	ORDER BY [Name];
END

GO

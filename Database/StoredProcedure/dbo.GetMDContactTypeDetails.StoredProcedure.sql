USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDContactTypeDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDContactType
-- =============================================
CREATE PROCEDURE [dbo].[GetMDContactTypeDetails]
	@ContactTypeID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [ContactTypeID]
       ,[Name]
       ,[Code]
       ,[IsActive]
       ,[EffectiveDate]    
	FROM
        [dbo].[MDContactType]  WITH (NOLOCK)
	WHERE
		[ContactTypeID] = @ContactTypeID
	ORDER BY [Name];
END

GO

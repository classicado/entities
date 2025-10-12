USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDAccreditationStatusByName]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all MDAccreditationBody for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDAccreditationStatusByName] 
    @Name VARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

		SELECT
			 [AccreditationStatusID]
			,[Name]
			,[Description]
			,[IsActive]
		FROM [MDAccreditationStatus] WITH(NOLOCK)
		WHERE 
			LOWER([Name]) = LTRIM(RTRIM(LOWER(@Name)))
END
GO

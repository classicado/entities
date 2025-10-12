USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDAccreditationStatuses]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all MDAccreditationBody for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDAccreditationStatuses]
    @AccreditationStatusID INT
AS
BEGIN
    SET NOCOUNT ON;

    SET @AccreditationStatusID = ISNULL(@AccreditationStatusID, 0);

    IF (@AccreditationStatusID = 0)
		SELECT
			 [AccreditationStatusID]
			,[Name]
			,[Description]
			,[IsActive]
		FROM 
			[MDAccreditationStatus] WITH(NOLOCK)
		WHERE  
			[IsInternalStatus] = 0
		ORDER BY
			[Name];
    ELSE
        SELECT
            [AccreditationStatusID]
            ,[Name]
            ,[Description]
            ,[IsActive]
        FROM [MDAccreditationStatus] WITH(NOLOCK)
        WHERE
            [AccreditationStatusID] = @AccreditationStatusID
		ORDER BY 
			[Name];		
END
GO

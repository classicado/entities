USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDGenderDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDGender
-- =============================================
CREATE PROCEDURE [dbo].[GetMDGenderDetails] 
	@GenderID INT
AS
    BEGIN
        SET NOCOUNT ON;

        SELECT
            [GenderID]
           ,[Name]
           ,[Code]
           ,[IsActive]
		   ,[EventCode]
        FROM
            [dbo].[MDGender] WITH (NOLOCK)
        WHERE
            [GenderID] = @GenderID
		ORDER BY Name;
    END



GO

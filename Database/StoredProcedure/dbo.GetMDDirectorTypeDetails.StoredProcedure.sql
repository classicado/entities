USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDDirectorTypeDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Nico Hougaard
-- Create date: 16-July-2015
-- Description:	Selects the details for the specified MDDirectorType OR Code
-- =============================================
CREATE PROCEDURE [dbo].[GetMDDirectorTypeDetails] 
	@DirectorTypeID INT,
	@Code varchar(10)
AS
    BEGIN
        SET NOCOUNT ON;
		IF @DirectorTypeID > 0
		
        SELECT
            [DirectorTypeID]
           ,[Name]
           ,[Code]
           ,[IsActive]
           ,[EffectiveDate]
        FROM
            [dbo].[MDDirectorType]  WITH (NOLOCK)
        WHERE
            [DirectorTypeID] = @DirectorTypeID
		ORDER BY Name;
			ELSE
					
        SELECT
            [DirectorTypeID]
           ,[Name]
           ,[Code]
           ,[IsActive]
           ,[EffectiveDate]
        FROM
            [dbo].[MDDirectorType]  WITH (NOLOCK)
        WHERE
            [Code] = @Code
		ORDER BY Name;
    END


GO

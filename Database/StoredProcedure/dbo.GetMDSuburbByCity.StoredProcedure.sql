USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDSuburbByCity]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date:
-- Description:	Gets suburb list by city
-- =============================================
CREATE PROCEDURE [dbo].[GetMDSuburbByCity] 
	@CityID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [SuburbID]
        ,[Name]        
    FROM
        [dbo].[MDSuburb] WITH(NOLOCK)
    WHERE
        [CityID] = @CityID
	ORDER BY Name
END

GO

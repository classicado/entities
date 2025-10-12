USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDWardListBySuburb]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date:
-- Description:	Gets ward list by suburb
-- =============================================
CREATE PROCEDURE [dbo].[GetMDWardListBySuburb] 
	@SuburbID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         WardID
        ,Code        
    FROM
        [dbo].[MDWard] WITH(NOLOCK)
    WHERE
        [SuburbID] = @SuburbID
	order by Code
END

GO

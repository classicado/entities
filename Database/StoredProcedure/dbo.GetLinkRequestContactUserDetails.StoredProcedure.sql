USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestContactUserDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestContactUser
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestContactUserDetails]
    @RequestContactID INT
   ,@UserID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestContactID]
        ,[UserID]
    FROM
        [dbo].[LinkRequestContactUser] WITH ( NOLOCK )
    WHERE
        [RequestContactID] = @RequestContactID AND
        [UserID] = @UserID;
END

GO

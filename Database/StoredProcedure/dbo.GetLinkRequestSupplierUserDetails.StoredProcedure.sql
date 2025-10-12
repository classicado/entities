USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierUserDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified LinkRequestSupplierTax
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierUserDetails]
    @RequestSupplierIdentificationID INT
   ,@UserID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [RequestSupplierIdentificationID]
        ,[UserId]
		,[RoleID]
		,[IsActive]
    FROM
        [dbo].[LinkRequestSupplierUser] WITH (NOLOCK)
    WHERE
        [RequestSupplierIdentificationID] = @RequestSupplierIdentificationID
        AND [UserID] = @UserID;
END


GO

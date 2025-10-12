USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetReportingUserOoSIdsByID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 2022-04-21
-- Description:	Get user reporting Organ of states
-- =============================================
CREATE PROCEDURE [dbo].[GetReportingUserOoSIdsByID]
	@UserID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
			[OrganOfStateID]
    FROM [dbo].[MultiLinkOrganOfStateUser] OSU WITH (NOLOCK)
    INNER JOIN [dbo].[User] U WITH (NOLOCK) ON OSU.[UserID] = U.[UserID]
    WHERE
        U.[UserID] = @UserID
END
GO

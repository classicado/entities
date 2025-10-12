USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemNotificationsListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-09-14
-- Description:	Selects a list of all SystemNotifications for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemNotificationsListSearch]
AS
BEGIN
    SET NOCOUNT ON;

	DECLARE @CurrDate DATETIME;
	SET @CurrDate = GETDATE();
		
    SELECT
         [SystemNotificationsID]
        ,[StartDate]
        ,[EndDate]
		,[Severity]
        ,[Description]
        ,[CreatedUserID]
        ,[CreatedDate]
        ,[EditUserID]
        ,[EditDate]
    FROM
        [dbo].[SystemNotifications] WITH(NOLOCK)
    WHERE
        @CurrDate BETWEEN [StartDate] AND [EndDate]
	ORDER BY
		[Severity];
END
GO

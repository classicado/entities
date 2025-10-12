USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDNotificationTypes]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- Usage exec [dbo].[GetCommodityGroups] 4, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetMDNotificationTypes]  
(
	@NotificationCategoryID INT
)
AS
    BEGIN
        SET NOCOUNT ON;
	
				SELECT 
					NotificationTypeID,
					Name,
			[Description]
				FROM
					MDNotificationType
				WHERE
			NotificationCategoryID = @NotificationCategoryID
			END


GO

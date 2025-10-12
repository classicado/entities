USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterNotificationSelections]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Retrieves list of DeleteMasterNotificationSelections
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterNotificationSelections]
(
	@MasterSupplierIdentificationID int
)
AS
BEGIN
	SET NOCOUNT ON;

	DELETE MasterNotification
	FROM   MasterNotification MN
	INNER JOIN LinkMasterSupplierNotification LMSN
					ON LMSN.MasterNotificationID = MN.MasterNotificationID
						AND LMSN.MasterSupplierIdentificationID = @MasterSupplierIdentificationID;
	
	DELETE FROM LinkMasterSupplierNotification WHERE MasterSupplierIdentificationID = @MasterSupplierIdentificationID;

END


GO

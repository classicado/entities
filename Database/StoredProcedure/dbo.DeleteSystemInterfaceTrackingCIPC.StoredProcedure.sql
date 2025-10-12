USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSystemInterfaceTrackingCIPC]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Delete from SystemInterfaceTrackingCIPC
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSystemInterfaceTrackingCIPC]
(
	@SystemInterfaceTrackingCIPCID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM SystemInterfaceTrackingCIPC WHERE SystemInterfaceTrackingCIPCID = @SystemInterfaceTrackingCIPCID
END

GO

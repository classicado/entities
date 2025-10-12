USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemInterfaceTrackingCIPCDetailsByCompanyNumber]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Gets the details for SystemInterfaceTrackingCIPC using the ID
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemInterfaceTrackingCIPCDetailsByCompanyNumber]
(
	@SACompanyNumber Varchar(50)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
    
	SELECT
		SystemInterfaceTrackingCIPCID,
		InterfaceTrackingStatusID,
		SACompanyNumber,
		CreatedDate,
		EditDate
	FROM
		SystemInterfaceTrackingCIPC
	WHERE
		SACompanyNumber = @SACompanyNumber
END

GO

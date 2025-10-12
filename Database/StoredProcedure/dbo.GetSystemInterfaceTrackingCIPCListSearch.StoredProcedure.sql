USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemInterfaceTrackingCIPCListSearch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	Gets the list for SystemInterfaceTrackingCIPC
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemInterfaceTrackingCIPCListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
    
	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
		SystemInterfaceTrackingCIPCID,
		InterfaceTrackingStatusID,
		SACompanyNumber,
		CreatedDate,
		EditDate
	FROM
		SystemInterfaceTrackingCIPC
	WHERE
		SACompanyNumber like '%'+@SearchValue+'%'
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierFlagDetail]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierFlagDetail]
(
	@MasterSupplierFlagDetailID int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SeleCT
		MasterSupplierFlagDetailID,
		MasterSupplierFlagID,
		SupplierFlagDetailID,
		Value,
		IsActive,
		EditDate,
		EditUser,
		CreatedDate,
		CreatedUserID
	FROM
		[MasterSupplierFlagDetail]
	WHERE
		MasterSupplierFlagDetailID = @MasterSupplierFlagDetailID
END
GO

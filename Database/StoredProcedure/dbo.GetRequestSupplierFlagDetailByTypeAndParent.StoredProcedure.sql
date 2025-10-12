USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierFlagDetailByTypeAndParent]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSupplierFlagDetailByTypeAndParent]
(
	@RequestSupplierFlagID Int,
	@SupplierFlagDetailID Int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SELECT
		RequestSupplierFlagDetailID,
		RequestSupplierFlagID,
		SupplierFlagDetailID,
		Value,
		IsActive,
		EditDate,
		EditUser,
		CreatedDate,
		CreatedUserID
	FROM
		RequestSupplierFlagDetail
	WHERE
		RequestSupplierFlagID = @RequestSupplierFlagID
		AND @SupplierFlagDetailID = SupplierFlagDetailID
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterSupplierFlagDetailAll]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterSupplierFlagDetailAll]
(
	@MasterSupplierFlagID Int,
	@SupplierFlagDetailID Int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    DELETE FROM MasterSupplierFlagDetail WHERE MasterSupplierFlagID = @MasterSupplierFlagID and SupplierFlagDetailID = @SupplierFlagDetailID
END
GO

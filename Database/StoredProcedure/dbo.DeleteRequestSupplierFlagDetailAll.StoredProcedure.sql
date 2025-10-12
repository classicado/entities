USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestSupplierFlagDetailAll]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestSupplierFlagDetailAll]
(
	@RequestSupplierFlagID Int,
	@SupplierFlagDetailID Int
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    DELETE FROM [RequestSupplierFlagDetail] WHERE RequestSupplierFlagID = @RequestSupplierFlagID and SupplierFlagDetailID = @SupplierFlagDetailID
END
GO

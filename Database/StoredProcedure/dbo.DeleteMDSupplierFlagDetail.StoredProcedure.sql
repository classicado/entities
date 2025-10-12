USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMDSupplierFlagDetail]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMDSupplierFlagDetail]
(
	@SupplierFlagDetailID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM [MDSupplierFlagDetail] WHERE SupplierFlagDetailID = @SupplierFlagDetailID
END
GO

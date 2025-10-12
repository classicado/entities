USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestSupplierFlag]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-30
-- Description:	Remove Request Supplier Flag
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRequestSupplierFlag]
	@RequestSupplierFlagID INT
AS
BEGIN
	SET NOCOUNT ON;

	DELETE FROM [dbo].[RequestSupplierFlag]
	WHERE [RequestSupplierFlagID] = @RequestSupplierFlagID;
END
GO

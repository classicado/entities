USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkMasterSupplierSupplierFlag]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-05-31
-- Description:	Delete Link Master Supplier Supplier Flag
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkMasterSupplierSupplierFlag]
	@MasterSupplierFlagID INT
AS
BEGIN
	SET NOCOUNT ON;

	DELETE FROM [dbo].[LinkMasterSupplierSupplierFlag]
	WHERE
		[MasterSupplierFlagID] = @MasterSupplierFlagID;
END
GO

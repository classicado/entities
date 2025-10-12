USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSupplierMasterFlags]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-06-02
-- Description:	Delete Master Supplier Flags
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSupplierMasterFlags]
	@MasterSupplierFlagID INT
AS
BEGIN
	SET NOCOUNT ON;

	DELETE FROM [dbo].[MasterSupplierFlag]
	WHERE
		[MasterSupplierFlagID] = @MasterSupplierFlagID;
END
GO

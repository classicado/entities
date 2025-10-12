USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterOwnership]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-06-02
-- Description:	Delete Master Ownership
-- =============================================
CREATE PROCEDURE [dbo].[DeleteMasterOwnership]
	@MasterOwnershipID INT
AS
BEGIN
	SET NOCOUNT ON;

	DELETE FROM [dbo].[MasterOwnership]
	WHERE 
		[MasterOwnershipID] = @MasterOwnershipID;
END
GO

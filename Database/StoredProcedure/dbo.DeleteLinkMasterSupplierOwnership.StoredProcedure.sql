USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkMasterSupplierOwnership]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-06-02
-- Description:	Delete Link Master Supplier Ownership By MasterSupplierID
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkMasterSupplierOwnership]
	@MasterSupplierID INT,
	@MasterDirectorID Int
AS
BEGIN
	SET NOCOUNT ON;
	
	DELETE FROM [dbo].[LinkMasterSupplierOwnership]
	WHERE 
		[MasterSupplierID] = @MasterSupplierID AND MasterOwnershipID = @MasterDirectorID
END
GO

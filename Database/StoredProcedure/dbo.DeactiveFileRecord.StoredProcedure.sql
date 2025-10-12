USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeactiveFileRecord]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[DeactiveFileRecord]
(
    @RequestOwnershipID int = 0, 
    @MasterOwnershipFileID int = 0
)
AS
BEGIN
    SET NOCOUNT ON;
	if(@RequestOwnershipID > 0)
	Begin
	UPDATE RequestOwnershipFIle SET Deleted = 1 
	WHERE RequestOwnershipID = @RequestOwnershipID
	END
	if(@MasterOwnershipFileID > 0)
	BEGIN
	UPDATE MasterOwnershipFile SET Deleted = 1 
	WHERE MasterOwnershipFileID = @MasterOwnershipFileID
	END
    
END
GO

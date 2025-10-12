USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeactiveBBBEEFileRecord]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE       PROCEDURE [dbo].[DeactiveBBBEEFileRecord]
(
    @RequestBBBEEFileID int = 0, 
    @MasterBBBEEFileID int = 0
)
AS
BEGIN
    SET NOCOUNT ON;
	if(@RequestBBBEEFileID > 0)
	Begin
	UPDATE RequestBBBEEFIle SET IsActive = 0 
	WHERE RequestBBBEEFileID = @RequestBBBEEFileID
	END
	if(@MasterBBBEEFileID > 0)
	BEGIN
	UPDATE MasterBBBEEFile SET IsActive = 0 
	WHERE MasterBBBEEFileID = @MasterBBBEEFileID
	END
    
END

select * from RequestBBBEEFIle where RequestBBBEEDetailsID = 2059
update RequestBBBEEFIle set Deleted = 0 where Deleted = 0
GO

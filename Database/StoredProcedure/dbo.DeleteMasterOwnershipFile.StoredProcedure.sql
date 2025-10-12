USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteMasterOwnershipFile]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[DeleteMasterOwnershipFile]
(
    @MasterOwnershipFileID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM MasterOwnershipFile
    WHERE
        MasterOwnershipFileID = @MasterOwnershipFileID
        

END
GO

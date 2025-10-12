USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestAddressPOAFile]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Delete the specified RequestAddressPOAFile
-- =============================================
CREATE   PROCEDURE [dbo].[DeleteRequestAddressPOAFile]
(
    @RequestAddressFileID int,
    @DeletedByUserID int
)
AS
BEGIN
	SET NOCOUNT ON;

    UPDATE RequestAddressPOAFile 
	SET Deleted = 1,
	DeletedByUserID = @DeletedByUserID,
	DeletedDate = GETDATE()
    WHERE RequestAddressFileID = @RequestAddressFileID
        

END
GO

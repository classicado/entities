USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRequestBBBEEFileByFileName]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nkosinathi Masemola
-- Create date:
-- Description:	Delete the specified RequestOwnershipFile
-- =============================================
CREATE       PROCEDURE [dbo].[DeleteRequestBBBEEFileByFileName]
(
    @FileName varchar(max),
    @CreatedUserID int
)
AS
BEGIN
	SET NOCOUNT ON;

	UPDATE RequestBBBEEFile SET Deleted = 1 ,DeletedByUserID = @CreatedUserID , DeletedDate = GetDate()  where Name = @FileName
 
END

select * from RequestBBBEEFile
GO

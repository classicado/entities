USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateRequestBBBEEFile]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[UpdateRequestBBBEEFile]
(
	@RequestBBBEEFileID int = 0,
    @RequestBBBEEDetailsID int = 0,
	@CreatedUserID int =0
)
AS
BEGIN
 if exists (select * from RequestBBBEEFile where CONVERT(DATE,createddate,120) = CONVERT(DATE, getdate(), 120)  and  RequestBBBEEDetailsID = 0 and RequestBBBEEFileID = @RequestBBBEEFileID and CreatedUserID = @CreatedUserID )
begin
update RequestBBBEEFile set RequestBBBEEDetailsID = @RequestBBBEEDetailsID  where RequestBBBEEFileID = @RequestBBBEEFileID and CreatedUserID = @CreatedUserID  and CONVERT(DATE,createddate,120) = CONVERT(DATE, GETDATE(), 120)
end
END
GO

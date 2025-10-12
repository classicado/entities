USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateRequestOwnershipFile]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE       PROCEDURE [dbo].[UpdateRequestOwnershipFile]
(
	@RequestOwnershipFIleID int = 0,
    @RequestOwnershipID int = 0,
	@CreatedUserID int =0
)
AS
BEGIN
 if exists (select * from RequestOwnershipFIle where CONVERT(DATE,createddate,120) = CONVERT(DATE, getdate(), 120)  and  requestOwnershipID = 0 and RequestOwnershipFIleID = @RequestOwnershipFIleID and CreatedUserID = @CreatedUserID )
begin
update RequestOwnershipFIle set requestOwnershipID = @RequestOwnershipID  where RequestOwnershipFIleID = @RequestOwnershipFIleID and CreatedUserID = @CreatedUserID  and CONVERT(DATE,createddate,120) = CONVERT(DATE, GETDATE(), 120)
end
END
GO

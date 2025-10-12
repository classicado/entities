USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateUserInboxRead]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateUserInboxRead]
(
	@UserInboxID UniqueIdentifier,
	@IsRead Bit
)
AS
BEGIN
	SET NOCOUNT ON;

    Update UserInbox set IsRead = @IsRead WHERE UserInboxID = @UserInboxID
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkOrganOfStateUser]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-04-13
-- Description:	Delete link to OoS for User ID
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkOrganOfStateUser] 
	-- Add the parameters for the stored procedure here
	@UserID int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	DELETE FROM [dbo].[LinkOrganOfStateUser]
	WHERE UserID = @UserID

	DELETE FROM MultiLinkOrganOfStateUser
	where UserID = @UserID

	update ContactDetails
	set WorkflowGroupIds = null
	where UserID = @UserID

END
GO

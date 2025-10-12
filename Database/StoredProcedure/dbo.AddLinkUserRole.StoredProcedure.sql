USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddLinkUserRole]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-04-12
-- Description:	Assign Role to user
-- =============================================
CREATE PROCEDURE [dbo].[AddLinkUserRole]
	-- Add the parameters for the stored procedure here
	@UserID int, 
	@RoleID int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO [dbo].[LinkUserRole]
           ([UserID]
           ,[RoleID])
     VALUES
           (@UserID
           ,@RoleID)
END

GO

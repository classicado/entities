USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddRFQItemDetail]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Author:		Abram Chesa Mmako
-- Create date: 20-04-2022
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[AddRFQItemDetail]
(
    @UserID int  
	,@ItemCode varchar(50)
	,@ItemDescription varchar(150)

)
AS
BEGIN
	SET NOCOUNT ON;

	Declare @userOoSId int;

	SELECT Top 1 @userOoSId = [OrganOfStateID]      
	FROM
        [LinkOrganOfStateUser]
	WHERE 
        UserID = @UserID
		
	INSERT INTO [dbo].[RFQItemDetail]
           ([OoSId]
           ,[ItemCode]
           ,[Description]
           ,[IsActive]
           ,[CreateUserId]
           ,[CreateDate]
		   ,[Deleted]
		   ,[EditDate]
		   ,[EditUserId])
     VALUES
           (@userOoSId
           ,@ItemCode
           ,@ItemDescription
           ,1
           ,@UserID
           ,GETDATE()
		   ,0
		   ,GETDATE()
		   ,@UserId)

END
GO

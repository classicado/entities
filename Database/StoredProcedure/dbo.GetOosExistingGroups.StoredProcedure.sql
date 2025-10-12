USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOosExistingGroups]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Author:		Abram Chesa Mmako
-- Create date: 20-04-2022
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[GetOosExistingGroups] 
(
	@searchGroupName varchar(50),
	@UserID int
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
		
	Select 
			GroupName,
			'Already exist' as [Description]
     FROM
           [dbo].[WorkflowGroup] 
	Where OrganOfStateId = @userOoSId 
	And (LOWER([GroupName]) LIKE '%' + LOWER(@searchGroupName) + '%' or @searchGroupName = '')
	AND [Deleted] = 0
	AND [IsActive] = 1
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetWorkflowgGroup]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Author:		Abram Chesa Mmako
-- Create date: 20-04-2022
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[GetWorkflowgGroup]
(
	@WorkflowGroupId int
)
AS
BEGIN
	SET NOCOUNT ON;

	select GroupName,
		   OrganOfStateId,
		   RolesIds,
		   (select c.Email from ContactDetails c where c.UserID = t.CreateUserId) as CreatedBy,
			t.CreateDate,
			(select c.Email from ContactDetails c where c.UserID = t.EditUserId) as EditedBy,
			t.EditDate
	from WorkflowGroup t
	where WorkflowGroupId = @WorkflowGroupId
END
GO

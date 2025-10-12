USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LinkOoSWorkflowGroup]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a ContactDetails
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/02/28
-- Description:	Added column [IsInternationalCellNo]
-- =============================================
-- Change History --
-- Author:		Wickus Odendaal
-- Create date: 2016/09/07
-- Description:	Removed column [IsInternationalCellNo]
-- =============================================
Create PROCEDURE [dbo].[LinkOoSWorkflowGroup] 
    @UserID INT
    ,@WorkflowGroupIds VARCHAR(max)
	,@RoleId int
	,@OrganOfStateId int
AS
BEGIN
    SET NOCOUNT ON;

	IF exists(
    	SELECT top 1 r.RoleID    
		FROM UserRole r WITH(NOLOCK)   
		where r.EventCode in ('ROLE_OOS_RFQ_DISTRIBUTOR'
						,'ROLE_OOS_RFQ_AUTHORISER'
						,'OOS_RFQ_OVERVIEW_ESCALATION'
						,'QUESTIONNAIRE_CREATOR'
						,'QUESTIONNAIRE_AUTHORISER'
						,'ROLE_OOS_VERIFICATION_AUTHORISER'
					    ,'ROLE_OOS_VERIFICATION_CREATOR'
						,'ROLE_OOS_VERIFICATION_ESCALATOR')
		and r.RoleID = @RoleId ) 
	Begin
			DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateId
			and RoleId = @RoleId

			insert into LinkOrganOfStateRoleWorkflowGroup (UserId,RoleId, WorkflowGroupId, OrganOfStateId)
			select @UserID,
				  @RoleId, 
				  value,
				  @OrganOfStateID
			from SPLIT_DELIMITED_STRING(@WorkflowGroupIds,',')
	END
END
GO

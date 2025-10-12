USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkOrganOfStateUser]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date: 30/06/2015
-- Description:	Inserts or updates an entry into LinkOrganOfStateUser
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkOrganOfStateUser]
(
	@OrganOfStateID int,
	@UserID int,
	@RoleID int,
	@OoSEmailMismatchReasonID int = null,
	@OoSEmailMismatchReason varchar(500) = null,
	@OoSWorkflowGroupIds varchar(max) = null,
	@RoleEventCode varchar(max) = null
)
AS
BEGIN
	SET NOCOUNT ON;	

	DECLARE @EventCode varchar(100);

	IF NOT EXISTS(SELECT 1 FROM [dbo].[LinkOrganOfStateUser] WITH(NOLOCK) WHERE UserID = @UserID)
	BEGIN
		INSERT INTO [dbo].[LinkOrganOfStateUser]
		(
			OrganOfStateID,
			UserID,
			RoleID,
			OoSEmailMismatchReasonID,
			OoSEmailMismatchReason
		)
		VALUES
		(
			@OrganOfStateID,
			@UserID,
			@RoleID,
			@OoSEmailMismatchReasonID,
			@OoSEmailMismatchReason
		)
	END
	ELSE
	BEGIN

		--Get old organ of state Id
		Declare @oldOrganOfStateID int = 0
		select @oldOrganOfStateID = OrganOfStateID 
		from [dbo].[LinkOrganOfStateUser]
		WHERE UserID = @UserID

		if	@oldOrganOfStateID <> @OrganOfStateID
		begin
			delete from LinkOrganOfStateRoleWorkflowGroup
			where UserId = @UserID
		end

		if	@oldOrganOfStateID <> @OrganOfStateID
		begin
			delete from MultiLinkOrganOfStateUser
			where UserID = @UserID
			and OrganOfStateID = @oldOrganOfStateID
		end

		UPDATE [dbo].[LinkOrganOfStateUser]
		SET OrganOfStateID = @OrganOfStateID, RoleID = @RoleID
		WHERE UserID = @UserID


		IF(@OoSEmailMismatchReasonID IS NOT NULL)
		BEGIN
			UPDATE [dbo].[LinkOrganOfStateUser]
			SET OoSEmailMismatchReasonID = @OoSEmailMismatchReasonID, OoSEmailMismatchReason = @OoSEmailMismatchReason
			WHERE UserID = @UserID
		END

		--update ContactDetails
		--set WorkflowGroupIds = @OoSWorkflowGroupIds,
		--    EditDate = GETDATE()
		--where UserID = @UserID

		if len(@RoleEventCode) > 0
		Begin
			declare @linkRoleId int = (select top 1 RoleID from UserRole where EventCode = @RoleEventCode);

		    DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateID
			and RoleId = @linkRoleId

			insert into LinkOrganOfStateRoleWorkflowGroup (UserId,RoleId, WorkflowGroupId, OrganOfStateId)
			select @UserID,
				  @linkRoleId, 
				  value,
				  @OrganOfStateID
			from SPLIT_DELIMITED_STRING(@OoSWorkflowGroupIds,',') a
			inner join WorkflowGroup g on g.WorkflowGroupId = a.VALUE
			and g.OrganOfStateId = @OrganOfStateID
		end

		if not exists(select top 1 a.RoleID 
					from LinkUserRole a
					where a.UserID = @UserID
					and RoleID = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_RFQ_DISTRIBUTOR'))
        begin
			DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateID
			and RoleId = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_RFQ_DISTRIBUTOR')
		end

		if not exists(select top 1 a.RoleID 
					from LinkUserRole a
					where a.UserID = @UserID
					and RoleID = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_RFQ_AUTHORISER'))
        begin
			DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateID
			and RoleId = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_RFQ_AUTHORISER')
		end

		if not exists(select top 1 a.RoleID 
					from LinkUserRole a
					where a.UserID = @UserID
					and RoleID = (select top 1 b.RoleID from UserRole b where b.EventCode = 'OOS_RFQ_OVERVIEW_ESCALATION'))
        begin
			DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateID
			and RoleId = (select top 1 b.RoleID from UserRole b where b.EventCode = 'OOS_RFQ_OVERVIEW_ESCALATION')
		end

		if not exists(select top 1 a.RoleID 
					from LinkUserRole a
					where a.UserID = @UserID
					and RoleID = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_QUESTIONNAIRE_CREATOR'))
        begin
			DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateID
			and RoleId = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_QUESTIONNAIRE_CREATOR')
		end

		if not exists(select top 1 a.RoleID 
					from LinkUserRole a
					where a.UserID = @UserID
					and RoleID = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_QUESTIONNAIRE_AUTHORISER'))
        begin
			DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateID
			and RoleId = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_QUESTIONNAIRE_AUTHORISER')
		end

		if not exists(select top 1 a.RoleID 
					from LinkUserRole a
					where a.UserID = @UserID
					and RoleID = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_VERIFICATION_AUTHORISER'))
        begin
			DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateID
			and RoleId = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_VERIFICATION_AUTHORISER')
		end

		if not exists(select top 1 a.RoleID 
					from LinkUserRole a
					where a.UserID = @UserID
					and RoleID = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_VERIFICATION_CREATOR'))
        begin
			DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateID
			and RoleId = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_VERIFICATION_CREATOR')
		end

		if not exists(select top 1 a.RoleID 
					from LinkUserRole a
					where a.UserID = @UserID
					and RoleID = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_VERIFICATION_ESCALATOR'))
        begin
			DELETE FROM LinkOrganOfStateRoleWorkflowGroup 
			WHERE UserId = @UserID
			and OrganOfStateId = @OrganOfStateID
			and RoleId = (select top 1 b.RoleID from UserRole b where b.EventCode = 'ROLE_OOS_VERIFICATION_ESCALATOR')
		end

	END
END
GO

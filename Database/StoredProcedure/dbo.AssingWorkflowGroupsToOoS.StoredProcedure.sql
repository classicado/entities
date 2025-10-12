USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AssingWorkflowGroupsToOoS]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Author:		Abram Chesa Mmako
-- Create date: 20-04-2022
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[AssingWorkflowGroupsToOoS]
(
    @TempTable AS [dbo].[GenericThreeColTable] READONLY
    ,@UserID int
)
AS
BEGIN
	SET NOCOUNT ON;

	IF EXISTS(select * from UserRole ur
		inner join LinkUserRole lur on ur.RoleID = lur.RoleID
		where ur.EventCode in ('ROLE_OOS_RFQ_DISTRIBUTOR'
						,'ROLE_OOS_RFQ_AUTHORISER'
						,'OOS_RFQ_OVERVIEW_ESCALATION'
						,'QUESTIONNAIRE_CREATOR'
						,'QUESTIONNAIRE_AUTHORISER'
						,'ROLE_OOS_VERIFICATION_AUTHORISER'
					    ,'ROLE_OOS_VERIFICATION_CREATOR'
						,'ROLE_OOS_VERIFICATION_ESCALATOR')
		and lur.UserID = @UserID)
	BEGIN
		update t
		set WorkflowGroupIds = v.ItemDescription
		From MultiLinkOrganOfStateUser t
		inner join @TempTable v on t.OrganOfStateID = cast(v.ItemCode as int)
		where t.UserID = @UserID
	END
END
GO

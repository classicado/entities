USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddMultiLinkOrganOfStateUser]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 06/04/2022
-- Description:	
-- =============================================
CREATE PROCEDURE [dbo].[AddMultiLinkOrganOfStateUser] 
(
	@OrganOfStateIDs varchar(max),
	@UserID int,
	@RoleID int,
	@OoSEmailMismatchReasonID int = null,
	@OoSEmailMismatchReason varchar(500) = null
)
AS
BEGIN
	SET NOCOUNT ON;	

	--Delink exsting organ of state
	delete  from MultiLinkOrganOfStateUser
	where UserID = @UserID

		IF EXISTS(select * from UserRole ur
				inner join LinkUserRole lur on ur.RoleID = lur.RoleID
				where ur.EventCode in ('ROLE_OOS_RFQ_DISTRIBUTOR'
						,'ROLE_OOS_RFQ_AUTHORISER'
						,'OOS_RFQ_OVERVIEW_ESCALATION'
						,'QUESTIONNAIRE_CREATOR'
						,'QUESTIONNAIRE_AUTHORISER'
						,'OOS_REPORTING_USER'
						,'ROLE_OOS_VERIFICATION_AUTHORISER'
					    ,'ROLE_OOS_VERIFICATION_CREATOR'
						,'ROLE_OOS_VERIFICATION_ESCALATOR')
				and lur.UserID = @UserID)
	BEGIN
		INSERT INTO [dbo].[MultiLinkOrganOfStateUser]
		(
			OrganOfStateID,
			UserID,
			RoleID,
			OoSEmailMismatchReasonID,
			OoSEmailMismatchReason
		)
		SELECT distinct [VALUE], @UserID, @RoleID,@OoSEmailMismatchReasonID,@OoSEmailMismatchReason
        FROM[dbo].[SPLIT_DELIMITED_STRING] (@OrganOfStateIDs,',')
	END
END
GO

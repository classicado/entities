USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetWorkflowRoleList]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetWorkflowRoleList]   --   
AS  
BEGIN   
		SET NOCOUNT ON    
		SELECT distinct          
		RoleID,          
		Name,          
		[Description],    
		[EventCode],          
		IsActive,       
		IsOoSRole      
		FROM          
		UserRole WITH(NOLOCK)   
		where EventCode in ('ROLE_OOS_RFQ_DISTRIBUTOR'
						,'ROLE_OOS_RFQ_AUTHORISER'
						,'OOS_RFQ_OVERVIEW_ESCALATION'
						,'QUESTIONNAIRE_CREATOR'
						,'QUESTIONNAIRE_AUTHORISER'
						,'ROLE_OOS_VERIFICATION_AUTHORISER'
					    ,'ROLE_OOS_VERIFICATION_CREATOR'
						,'ROLE_OOS_VERIFICATION_ESCALATOR')  
	order by [Name]
end
GO

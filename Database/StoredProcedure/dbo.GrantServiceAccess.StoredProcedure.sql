USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GrantServiceAccess]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2015/04/29
-- Description:	Checks if the user has access to the specified controller and action
-- =============================================
CREATE  PROCEDURE [dbo].[GrantServiceAccess]
( 
  @ActionName varchar(200) 
 ,@ControllerName varchar(200)
 ,@ActionEventCode varchar(200) 
 ,@SystemViewEventCode varchar(200) 
 ,@UserRoledIDEventCode varchar(200) 
 )
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;   



	declare @ServiceControllerID int = ( select top 1 ServiceControllerID from ServiceControllers where ControllerName  = @ControllerName)
	declare @ServiceActionID int = ( select top 1 s.ServiceActionID from ServiceActions s where s.ActionName = @ActionName)
	declare @UserRoleID int = ( select top 1 s.RoleID FROM UserRole s where s.EventCode = @UserRoledIDEventCode)
	declare @SystemViewID int = ( select top 1 s.SystemViewID from SystemViews s where s.EventCode = @SystemViewEventCode)
	declare @SystemActionID int = ( select top 1 s.SystemActionID from SystemActions s where s.EventCode = @ActionEventCode)

	
	If @ServiceActionID IS  NULL
	begin
	
		 insert into ServiceActions Values(@ActionName)  
		  set @ServiceActionID  = ( select top 1 s.ServiceActionID from ServiceActions s where s.ActionName = @ActionName)
	end 
	
	
	If @ServiceControllerID IS  NULL
	begin
	
		 insert into ServiceControllers Values(@ControllerName)  
		  set @ServiceControllerID  = ( select top 1 ServiceControllerID from ServiceControllers where ControllerName  = @ControllerName)
	end 
	 

 IF @UserRoleID is not null AND @ServiceControllerID is not null AND @ServiceActionID is not null
  BEGIN

           declare @ServiceControllerActionID int = ( select top 1 sca.ServiceControllerActionID
													  from ServiceControllerActions sca 
														where SystemActionID = @SystemActionID 
														AND ServiceActionID = @ServiceActionID
														AND ServiceControllerID = @ServiceControllerID
														)

			if @ServiceControllerActionID is null
			BEGIN 
			   insert into ServiceControllerActions Values(@SystemActionID, @ServiceActionID ,@ServiceControllerID)

			   set  @ServiceControllerActionID  = ( select top 1 sca.ServiceControllerActionID
													  from ServiceControllerActions sca 
														where SystemActionID = @SystemActionID 
														AND ServiceActionID = @ServiceActionID
														AND ServiceControllerID = @ServiceControllerID
														)
			end

			  IF @ServiceControllerActionID is not null
			  BEGIN 

					IF not exists ( select top 1 1 from LinkViewServiceActions l  where l.ServiceControllerActionID =  @ServiceControllerActionID And  l.SystemviewID = @SystemViewID)
						BEGIN 
							insert into LinkViewServiceActions VALUES(@ServiceControllerActionID,@SystemViewID)
						END
					
  
   

                 declare @LinkViewActionID int = (select top 1 s.LinkViewActionID from LinkViewActions s
															 where s.SystemViewID = @SystemViewID 
															 AND s.SystemActionID = @SystemActionID)

				  IF @LinkViewActionID is null
						BEGIN 
							insert into LinkViewActions VALUES (@SystemViewID , @SystemActionID) 
							set @LinkViewActionID   = (select top 1 s.LinkViewActionID from LinkViewActions s
															 where s.SystemViewID = @SystemViewID 
															 AND s.SystemActionID = @SystemActionID)
						END



					---select * from LinkRoleViewActions
		
					

	  
			    declare @LinkRoleViewActionID int = (select top 1 s.LinkRoleViewActionID 
			    from [LinkRoleViewActions] s
																		 where s.RoleID =  @UserRoleID
																		 AND s.LinkViewActionID = @LinkViewActionID)

				IF @LinkRoleViewActionID is null 
				BEGIN
					  insert into [LinkRoleViewActions] Values(@UserRoleID , @LinkViewActionID)
				END
 
		END
END

END

GO

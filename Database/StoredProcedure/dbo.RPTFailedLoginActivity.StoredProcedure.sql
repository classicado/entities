USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTFailedLoginActivity]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 05-05-2015
-- Description:	Selects the detail for the Action Log Report.
-- Usage: EXEC [dbo].[RPTFailedLoginActivity] 3227, NULL, '2015/08/01', '2020/11/02'  adolf.mapadimeng@treasury.gov.za
-- Usage: EXEC [dbo].[RPTFailedLoginActivity] 3227 
-- =============================================
CREATE PROCEDURE [dbo].[RPTFailedLoginActivity]  
	@UserID INT = NULL
	,@UserEmailAddress varchar(200) = NULL
	,@StartDate DATETIME= NULL
	,@EndDate DATETIME= NULL 
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
  
    DECLARE @EndDateTime DATETIME; 
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	SET @EndDateTime = CAST(@EndDate + N'23:59:59' AS DATETIME); 

	IF (@UserID IS  NULL)
		BEGIN
			SET @UserID = (SELECT [UserID] FROM [dbo].[ContactDetails] WITH(NOLOCK) WHERE [Email] = @UserEmailAddress); 
		END

	IF (@UserEmailAddress IS  NULL)
		BEGIN
			SET @UserEmailAddress = (SELECT Email FROM [dbo].[ContactDetails] WITH(NOLOCK) WHERE UserID = @UserID); 
		END  

    SET @UserGuidID = (SELECT UserIdentity FROM [dbo].[User] WITH(NOLOCK) WHERE [UserID] = @UserID);
	 

	select   
		 l.Email 
		,l.CellphoneNumber as 'Cellphone'
		,l.Date as 'Date'
		,l.Message	
	 
	from [log] l with(nolock)
	where
	
	(
		( l.Thread = 'ERROR' 
		  and l.Logger = 'CentralSupplierDatabase.Business::Authorization:AutenticateUser'
		  and l.Message like  'User '+CAST(@UserID as varchar(20))+'%'
		) 
	OR
		( l.Thread = 'Warning' 
		  and l.Logger = 'CentralSupplierDatabase.Business::Authorization:ValidateOTP'
		  and l.Message like  'User Identity '+CAST(@UserGuidID as varchar(200))+'%'
		)  
	OR
		( l.Thread = 'Warning' 
		  and l.Logger = 'CentralSupplierDatabase.Business::Authorization:AutenticateUser'
		  and l.Message like  'User '+CAST(@UserEmailAddress as varchar(200))+'%'
		) 

	)
	 and  (  (@StartDate IS  NULL) or (l.Date BETWEEN @StartDate AND @EndDateTime))
	 
	  
	--order by l.LogId DESC 
	 
END
GO

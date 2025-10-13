USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedFunction [dbo].[fn_ValidateSession]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jemaine Shezi
-- Create date:	2016-12-01
-- Description:	Validates user token
-- =============================================
CREATE FUNCTION [dbo].[fn_ValidateSession] (@Token VARCHAR(36))
RETURNS INT
AS
    BEGIN
	   DECLARE @UserID INT= 0;
	   DECLARE @TokenExpireDateTime DATETIME= NULL;
	   IF @Token IS NOT NULL
	   BEGIN
		  -- Get token info
		  SELECT @UserID = UserID, @TokenExpireDateTime = TokenExpireDateTime 
		  FROM dbo.UserLogin WITH (NOLOCK)
		  WHERE Token = CAST(@Token AS UNIQUEIDENTIFIER);

		  -- Check token status
		  IF(@UserID !> 0 OR @TokenExpireDateTime < GETDATE())
		  BEGIN
			 SET @UserID = 0;
		  END;
	   END;
	   RETURN @UserID;
    END;
GO

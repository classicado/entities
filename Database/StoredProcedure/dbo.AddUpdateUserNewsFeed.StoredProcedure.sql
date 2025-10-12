USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateUserNewsFeed]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a SystemNews
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateUserNewsFeed]
(
    @UserNewsFeedID int,
    @SystemNewsID int,
    @UserID int,
	@ReadDate datetime,
	@UserNewsFeedIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@UserNewsFeedID = 0)
BEGIN

	INSERT INTO [dbo].[UserNewsFeed]
	(
		[SystemNewsID],
		[UserID],
		[ReadDate]
    
	)
	VALUES
	(
		@SystemNewsID,
		@UserID,
		@ReadDate
    
	)

	SET @UserNewsFeedIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

	UPDATE [dbo].[UserNewsFeed]
	SET
		[SystemNewsID] = @SystemNewsID,
		[UserID] = @UserID,
		[ReadDate] = @ReadDate
    
	WHERE
		UserNewsFeedID = @UserNewsFeedID    

	SET @UserNewsFeedIDOut = @UserNewsFeedID

END
END

GO

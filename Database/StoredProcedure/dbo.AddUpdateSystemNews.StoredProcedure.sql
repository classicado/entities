USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSystemNews]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a SystemNews
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSystemNews]
(
    @SystemNewsID int,
    @SystemNewsCategoryID int,
	@Title Varchar(100),
    @IsActive bit,
    @IsPinned bit,
    @DatePosted datetime,
    @Summary varchar(500),
    @NewsContent text,
    @CoverImage image,
    @CreatedDate datetime,
    @CreatedUserID int,
    @EditDate datetime,
    @EditUserID int,
    @SystemNewsIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@SystemNewsID = 0)
BEGIN

	INSERT INTO [dbo].[SystemNews]
	(
		[SystemNewsCategoryID],
		[Title],
		[IsActive],
		[IsPinned],
		[DatePosted],
		[Summary],
		[NewsContent],
		[CoverImage],
		[CreatedDate],
		[CreatedUserID],
		[EditDate],
		[EditUserID]
    
	)
	VALUES
	(
		@SystemNewsCategoryID,
		@Title,
		@IsActive,
		@IsPinned,
		@DatePosted,
		@Summary,
		@NewsContent,
		@CoverImage,
		@CreatedDate,
		@CreatedUserID,
		@EditDate,
		@EditUserID
    
	)

	SET @SystemNewsIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

	UPDATE [dbo].[SystemNews]
	SET
		[SystemNewsCategoryID] = @SystemNewsCategoryID,
		[Title] = @Title,
		[IsActive] = @IsActive,
		[IsPinned] = @IsPinned,
		[DatePosted] = @DatePosted,
		[Summary] = @Summary,
		[NewsContent] = @NewsContent,
		[CoverImage] = IIF(@CoverImage is null, [CoverImage], @CoverImage),
		[EditDate] = @EditDate,
		[EditUserID] = @EditUserID
    
	WHERE
		SystemNewsID = @SystemNewsID    

	SET @SystemNewsIDOut = @SystemNewsID

END
END
GO

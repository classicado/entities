USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSystemNewsCategories]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDSystemNewsCategories
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSystemNewsCategories]
(
    @SystemNewsCategoryID int,
    @Name varchar(200),
    @Code varchar(10),
    @IsActive bit,
    @EffectiveDate datetime,
    @IconUrl varchar(500),
    @IconColorCode varchar(50),
    @ShowFromAndToDate bit,
    @PopulateSystemNotifications bit,
    @SystemNewsCategoryIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@SystemNewsCategoryID = 0)
BEGIN

	INSERT INTO [dbo].[MDSystemNewsCategories]
	(
		[Name],
		[Code],
		[IsActive],
		[EffectiveDate],
		[IconUrl],
		[IconColorCode],
		[ShowFromAndToDate],
		[PopulateSystemNotifications]
    
	)
	VALUES
	(
		@Name,
		@Code,
		@IsActive,
		@EffectiveDate,
		@IconUrl,
		@IconColorCode,
		@ShowFromAndToDate,
		@PopulateSystemNotifications
    
	)

	SET @SystemNewsCategoryIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

	UPDATE [dbo].[MDSystemNewsCategories]
	SET
		[Name] = @Name,
		[Code] = @Code,
		[IsActive] = @IsActive,
		[EffectiveDate] = @EffectiveDate,
		[IconUrl] = @IconUrl,
		[IconColorCode] = @IconColorCode,
		[ShowFromAndToDate] = @ShowFromAndToDate,
		[PopulateSystemNotifications] = @PopulateSystemNotifications
    
	WHERE
		SystemNewsCategoryID = @SystemNewsCategoryID
    

	SET @SystemNewsCategoryIDOut = @SystemNewsCategoryID

END
END
GO

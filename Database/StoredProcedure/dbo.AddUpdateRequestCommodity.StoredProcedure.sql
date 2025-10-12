USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestCommodity]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestCommodity
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestCommodity]
(
    @RequestCommodityID int,
    @MasterCommodityID int,
    @Name varchar(100),
    @Description text,
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @IsActive bit,
	@NationWide bit,
	@ProvinceWide bit,
	@RequestCommodityIDOUT int OUT ,
	@SubmitDate DATETIME = null
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RequestCommodityID = 0)
	BEGIN

	INSERT INTO [dbo].[RequestCommodity]
	(
		[Name],
		[Description],
		[CreatedUserID],
		[CreatedDate],
		[EditUserID],
		[EditDate],
		[IsActive],
		[NationWide],
		[ProvinceWide],
		[MasterCommodityID],
		[SubmitDate]  
	)
	VALUES
	(
		@Name,
		@Description,
		@CreatedUserID,
		@CreatedDate,
		@EditUserID,
		@EditDate,
		@IsActive,
		@NationWide,
		@ProvinceWide,
		@MasterCommodityID,
		@SubmitDate  
	)

	SET @RequestCommodityIDOUT = SCOPE_IDENTITY()

	END
ELSE
	BEGIN

	UPDATE [dbo].[RequestCommodity]
	SET
		[Name] = @Name,
		[Description] = @Description,
		[CreatedUserID] = @CreatedUserID,
		[CreatedDate] = @CreatedDate,
		[EditUserID] = @EditUserID,
		[EditDate] = @EditDate,
		[IsActive] = @IsActive,
		[NationWide] = @NationWide,
		[ProvinceWide] = @ProvinceWide,
		[MasterCommodityID] = @MasterCommodityID,
		[SubmitDate] = @SubmitDate
	WHERE	
		[RequestCommodityID] = @RequestCommodityID

    END
END

GO

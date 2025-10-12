USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterCommodity]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MasterCommodity
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterCommodity]
(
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
	@MasterCommodityIDOUT int OUT  
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@MasterCommodityID = 0)
	BEGIN
		INSERT INTO [dbo].[MasterCommodity]
		(
			[Name],
			[Description],
			[CreatedUserID],
			[CreatedDate],
			[EditUserID],
			[EditDate],
			[IsActive],
			[NationWide],
			[ProvinceWide]    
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
			@ProvinceWide    
		)

		SET @MasterCommodityIDOUT = SCOPE_IDENTITY()
	END
ELSE
	BEGIN
		UPDATE [dbo].[MasterCommodity]
		SET			
			[Name] = @Name,
			[Description] = @Description,
			[CreatedUserID] = @CreatedUserID,
			[CreatedDate] = @CreatedDate,
			[EditUserID] = @EditUserID,
			[EditDate] = @EditDate,
			[IsActive] = @IsActive,
			[NationWide] = @NationWide,
			[ProvinceWide] = @ProvinceWide  
		WHERE
			[MasterCommodityID] = @MasterCommodityID
	END
END

GO

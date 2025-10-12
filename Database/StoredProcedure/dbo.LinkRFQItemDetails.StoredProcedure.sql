USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[LinkRFQItemDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================
-- Author:		Abram Chesa Mmako
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE     PROCEDURE [dbo].[LinkRFQItemDetails]
(
    @CSDRFQCode uniqueidentifier
	,@ItemCode varchar(200)
	,@ItemDescription varchar(200)
	,@CommodityId int
	,@UnitMeasureId int
	,@Quantity DECIMAL(18,3)
	,@UserID int
	,@CommodityClassCode varchar(50)
)
AS
BEGIN
	SET NOCOUNT ON;

	Declare @userOoSId int;

	SELECT Top 1 @userOoSId = [OrganOfStateID]      
	FROM
        [LinkOrganOfStateUser]
	WHERE 
        UserID = @UserID

	IF EXISTS(SELECT 1 FROM RFQItemDetail 
				Where ItemCode = @ItemCode
				and [Description] = @ItemDescription
				and OoSId = @userOoSId) 
	BEGIN
			IF EXISTS(SELECT 1 FROM LinkRFQItemDetail l
					INNER JOIN RFQItemDetail r on l.RFQItemDetailId = r.RFQItemDetailId
				Where r.ItemCode = @ItemCode
				and r.[Description] = @ItemDescription
				and l.CommodityId = @CommodityId
				and r.OoSId = @userOoSId
				and l.CSDRFQCode = @CSDRFQCode)
				BEGIN
					UPDATE l
				    SET l.[CommodityId] = @CommodityId
						,l.RFQItemDetailId = (SELECT TOP 1 RFQItemDetailId FROM RFQItemDetail 
										Where ItemCode = @ItemCode
										and [Description] = @ItemDescription)
						,l.Quantity = @Quantity
						,l.UnitMeasureId = @UnitMeasureId
						,l.CSDRFQCode = @CSDRFQCode
						,l.CommodityClassCode = @CommodityClassCode
					FROM LinkRFQItemDetail l
					INNER JOIN RFQItemDetail r on l.RFQItemDetailId = r.RFQItemDetailId
					Where [CommodityId] = @CommodityId
					and r.ItemCode = @ItemCode
					and r.[Description] = @ItemDescription

				END
				ELSE
				BEGIN
					INSERT INTO [dbo].[LinkRFQItemDetail]
				   ([CommodityId]
				   ,RFQItemDetailId
				   ,Quantity
				   ,UnitMeasureId
				   ,CSDRFQCode
				   ,CommodityClassCode)
			 VALUES
				   (@CommodityId
				   ,(SELECT TOP 1 RFQItemDetailId FROM RFQItemDetail 
						Where ItemCode = @ItemCode
						and [Description] = @ItemDescription)
				   ,@Quantity
				   ,@UnitMeasureId
				  ,@CSDRFQCode
				  ,@CommodityClassCode)
				END

	END
	ELSE
	BEGIN
		
	INSERT INTO [dbo].[RFQItemDetail]
           ([OoSId]
           ,[ItemCode]
           ,[Description]
           ,[IsActive]
           ,[CreateUserId]
           ,[CreateDate]
		   ,[Deleted]
		   ,EditDate
		   ,EditUserId)
     VALUES
           (@userOoSId
           ,@ItemCode
           ,@ItemDescription
           ,1
           ,@UserID
           ,GETDATE()
		   ,0
		   ,GETDATE()
		   ,@UserID)

		--Link the just inserted Item detail
		INSERT INTO [dbo].[LinkRFQItemDetail]
           ([CommodityId]
           ,RFQItemDetailId
           ,Quantity
           ,UnitMeasureId
		   ,CSDRFQCode
		   ,CommodityClassCode)
     VALUES
           (@CommodityId
           ,(SELECT TOP 1 RFQItemDetailId FROM RFQItemDetail 
				Where ItemCode = @ItemCode
				and [Description] = @ItemDescription)
           ,@Quantity
		   ,@UnitMeasureId
          ,@CSDRFQCode
		  ,@CommodityClassCode)

	END
END
GO

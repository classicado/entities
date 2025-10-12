USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateLinkRFQItemDetails]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================
-- Author:		Abram Chesa Mmako
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
Create   PROCEDURE [dbo].[UpdateLinkRFQItemDetails]
(
	 @ItemCode varchar(200)
	,@ItemDescription varchar(200)
	,@CommodityId int
	,@UnitMeasureId int
	,@Quantity decimal
	,@LinkRFQItemDetailId int
	,@UserID int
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
			UPDATE [dbo].[LinkRFQItemDetail]
            SET [CommodityId] = @CommodityId,
				RFQItemDetailId = (SELECT TOP 1 RFQItemDetailId FROM RFQItemDetail 
								Where ItemCode = @ItemCode
								and [Description] = @ItemDescription
								and OoSId = @userOoSId),
				Quantity = @Quantity,
				UnitMeasureId = @UnitMeasureId
		 WHERE LinkRFQItemDetailId = @LinkRFQItemDetailId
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
		    UPDATE [dbo].[LinkRFQItemDetail]
            SET [CommodityId] = @CommodityId,
				RFQItemDetailId = (SELECT TOP 1 RFQItemDetailId FROM RFQItemDetail 
								Where ItemCode = @ItemCode
								and [Description] = @ItemDescription
								and OoSId = @userOoSId),
				Quantity = @Quantity,
				UnitMeasureId = @UnitMeasureId
		 WHERE LinkRFQItemDetailId = @LinkRFQItemDetailId

	END
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRFQItemDetail]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date:
-- Description:	Delete the SupplierRestriction by supplier number
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRFQItemDetail]
(
    @rfqItemDetailId int,
	@UserId int
)
AS
BEGIN
	SET NOCOUNT ON;

	BEGIN TRANSACTION [Tran1]

	 BEGIN TRY

	Delete from [dbo].[RFQItemDetail] 
	--SET Deleted = 1,
	--	EditDate = GETDATE(),
	--	EditUserID = @UserId
	where RFQItemDetailId = @rfqItemDetailId

      COMMIT TRANSACTION [Tran1]

  END TRY

  BEGIN CATCH

      ROLLBACK TRANSACTION [Tran1]

  END CATCH 
END
GO

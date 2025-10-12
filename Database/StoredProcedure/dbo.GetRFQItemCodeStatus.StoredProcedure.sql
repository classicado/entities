USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQItemCodeStatus]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Hlayiseka Makaringi
-- Create date: 2022-07-01
-- Description:	Get Status of an Detail Item by it's Code. [GetRFQItemCodeStatus] "3456", 3276
-- =============================================
CREATE PROCEDURE [dbo].[GetRFQItemCodeStatus]
	-- Add the parameters for the stored procedure here
	@RFQItemCode VARCHAR(20),
    @UserID int  
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	

	DECLARE @RFQItemCodeActive BIT = 0;

	IF EXISTS (SELECT 1 FROM [dbo].[RFQItemDetail]  WITH(NOLOCK) 
				WHERE Lower(ItemCode) LIKE Lower(@RFQItemCode)
					AND Deleted = 0
					AND IsActive = 1
					AND OoSId = (	SELECT Top 1 [OrganOfStateID] FROM [LinkOrganOfStateUser] WHERE UserID = @UserID) 
					)
		BEGIN
			SET @RFQItemCodeActive = 1
		END

	SELECT @RFQItemCodeActive RFQItemCodeActive
END

select * FROM [dbo].[RFQItemDetail]
GO

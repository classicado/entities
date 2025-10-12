USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMaintainItemDetailListCount]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Author:		Abram Chesa Mmako
-- Create date: 20-04-2022
-- Description:	
-- =============================================
CREATE   PROCEDURE [dbo].[GetMaintainItemDetailListCount] 
(
    @UserID int  
	,@itemCode varchar(50)
	,@itemDescription varchar(150)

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
		
	Select 
          COUNT(*) AS TotalCount
     FROM
           [dbo].[RFQItemDetail] r
	Where OoSId = @userOoSId 
	And (LOWER([ItemCode]) LIKE '%' + LOWER(@itemCode) + '%' or @itemCode = '')
	And (LOWER([Description]) LIKE '%' + LOWER(@itemDescription) + '%' or  @itemDescription = '')
	AND [Deleted] = 0
END
GO

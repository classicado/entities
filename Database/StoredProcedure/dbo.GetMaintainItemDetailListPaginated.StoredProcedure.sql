USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMaintainItemDetailListPaginated]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Author:		Abram Chesa Mmako
-- Create date: 20-04-2022
-- Description:	
-- =============================================
Create     PROCEDURE [dbo].[GetMaintainItemDetailListPaginated] 
(
    @UserID int  
	,@itemCode varchar(50)
	,@itemDescription varchar(150)
	,@PageNumber            INT = 1,    -- New parameter for the page number
    @PageSize              INT = 15    -- New parameter for the page size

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
		
	--select 	@userOoSId
	Select 
           RFQItemDetailId
           ,[ItemCode]
           ,[Description] as ItemDescription
           ,(Case [IsActive]
				when 1 then 'Active'
				when 0 then 'Inactive'
				end) as [Status]
           ,(select top 1 c.Email from ContactDetails c where c.UserID = r.[CreateUserId]) as CreatedBy
           ,[CreateDate]
		   ,EditDate
		   	,(case 
				WHEN EditUserId IS NULL  Then '' 
				Else (select top 1 c.Email from ContactDetails c where c.UserID = r.EditUserId) END) As EditedBy,
			(select top 1 c.RFQItemDetailId 
			 from LinkRFQItemDetail c where c.RFQItemDetailId = r.RFQItemDetailId)  As LinkedRFQItemDetailId
			
     FROM
           [dbo].[RFQItemDetail] r
	Where OoSId = @userOoSId 
	And (LOWER([ItemCode]) LIKE '%' + LOWER(@itemCode) + '%' or @itemCode = '')
	And (LOWER([Description]) LIKE '%' + LOWER(@itemDescription) + '%' or  @itemDescription = '')
	AND [Deleted] = 0
	Order by r.RFQItemDetailId
	OFFSET ((@PageNumber - 1) * @PageSize) ROWS
    FETCH NEXT @PageSize ROWS ONLY;
END
GO

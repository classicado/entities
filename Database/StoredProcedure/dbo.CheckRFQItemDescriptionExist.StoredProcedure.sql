USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckRFQItemDescriptionExist]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 2021-10-06
-- Description:	Check if there is an existing GMC ref number with the same GMC ref.
-- =============================================
CREATE PROCEDURE [dbo].[CheckRFQItemDescriptionExist]
	-- Add the parameters for the stored procedure here
	@RFQItemDescription VARCHAR(150),
    @UserID int  
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	Declare @userOoSId int;

	SELECT Top 1 @userOoSId = [OrganOfStateID]      
	FROM
        [LinkOrganOfStateUser]
	WHERE 
        UserID = @UserID

	DECLARE @RFQItemDescriptionExist BIT = 0;

	IF EXISTS (SELECT 1 FROM [dbo].[RFQItemDetail]  WITH(NOLOCK) WHERE Lower([Description]) LIKE Lower(@RFQItemDescription)
					AND Deleted = 0
					--AND IsActive = 1
					AND OoSId =  @userOoSId)
		BEGIN
			SET @RFQItemDescriptionExist = 1
		END

	SELECT @RFQItemDescriptionExist RFQItemDescriptionExist
END
GO

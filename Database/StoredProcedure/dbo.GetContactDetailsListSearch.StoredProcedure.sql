USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetContactDetailsListSearch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all ContactDetails for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetContactDetailsListSearch]
	@SearchValue VARCHAR(500)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '');

	SELECT
            [ContactDetailsID]
           ,[UserID]
           ,[RequestContactID]
           ,[Email]
           ,[Name]
           ,[Surname]
           ,[TelephoneNumber]
           ,[CellphoneNumber]
           ,[FaxNumber]
           ,[TollFreeNumber]
           ,[WebsiteAddress]
           ,[CreatedUserID]
           ,[CreateDate]
           ,[EditUserID]
           ,[EditDate]
	FROM
        [dbo].[ContactDetails] WITH(NOLOCK)
	WHERE
		([Name] Like '%' + @SearchValue + '%')
	ORDER BY
		[Name];
END

GO

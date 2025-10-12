USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSGetSearchResultsInclNameRPT]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- EXEC FTSGetSearchResultsInclNameRPT 3205
-- =============================================
CREATE PROCEDURE [dbo].[FTSGetSearchResultsInclNameRPT]
(
	
	@InputUserID Int 
)
AS
BEGIN
	SET NOCOUNT ON;

	--Check if this user has any entry flagged to addToReport  
	DECLARE @hasAddedToReport bit = 0; 
	SET @hasAddedToReport = (select count(1)  from SearchResults r with(nolock) where r.UserID = @InputUserID and r.AddToReport = 1  and DATEADD(minute, 15,r.SearchDateTime ) > GETDATE()  )   

    SELECT
		RowNumber
		,MasterSupplierIdentificationID
		,SupplierNumber
		,LegalName
		,TradingName 
		,ISNULL(l.PreferedContactName,'***')  AS 'Name'
		,ISNULL(l.PreferedContactSurname,'***')  AS 'Surname'
		,ISNULL(l.PreferedContactEmail,'***')  AS 'EmailAddress'
		,ISNULL(l.PreferedContactCellphone,'***')  AS 'CellphoneNumber' 
		,RestrictedSupplier
		,LocalAddress
		,RegistrationCode
		,TaxStatus
		,Restricted
		,Active
		,InBusiness
		,UserID
	FROM SearchResults with(nolock)
	LEFT JOIN SupplierSearchViewContactDetailsLog l with(nolock) on l.ViewedSupplierNumber = SupplierNumber and l.ViewerUserID = @InputUserID and  DATEADD(minute, 15,l.CreatedDate) > GETDATE()  
	WHERE UserID =  	@InputUserID
	and (  @hasAddedToReport = 0   or AddToReport = 1  )  
	ORDER BY RowNumber

END 
GO

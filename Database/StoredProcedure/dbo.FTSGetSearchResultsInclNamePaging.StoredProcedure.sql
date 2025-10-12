USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSGetSearchResultsInclNamePaging]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[FTSGetSearchResultsInclNamePaging]
(
	@RowNumberCurrent Bigint,
	@RowNumberMax Bigint,
	@InputUserID Int
)
AS
BEGIN
	SET NOCOUNT ON;

    SELECT
		RowNumber
		,MasterSupplierIdentificationID
		,SupplierNumber
		,LegalName
		,TradingName
		,[Name]
		,[Surname]
		,[EmailAddress]
		,[CellphoneNumber]
		,RestrictedSupplier
		,LocalAddress
		,LocalPreferredAddress
		,RegistrationCode
		,TaxStatus
		,Restricted
		,Active
		,InBusiness
		,
		(select top 1 t.Code from MasterSupplierDetail d 
		INNER JOIN MDBBBEEEnterpriseType t on t.EnterpriseTypeID = d.TotalAnnualTurnoverID 
		where d.MasterSupplierIdentificationID = SearchResults.MasterSupplierIdentificationID)	  as SupplierEnterpriseType 
		,
		(Select STUFF((SELECT '#' + CONCAT( b.Name ,' ',ma.Description  ) 
			FROM  LinkMasterSupplierAccreditation la 
				inner join MasterAccreditation ma on ma.MasterAccreditationID=la.MasterAccreditationID
				inner join MDAccreditationBody b on b.AccreditationBodyID=ma.AccreditationBodyID  
				where ma.IsActive  = 1 and la.MasterSupplierIdentificationID = SearchResults.MasterSupplierIdentificationID
			FOR XML PATH('')), 1, 1, '') ) as SupplierAccreditations 
		,
					
		(select top 1 c.Name  from LinkMasterSupplierBBBEEDetails l 
		INNER JOIN MasterBBBEEDetails d on l.MasterBBBEEDetailsID = d.MasterBBBEEDetailsID
		INNER JOIN MDBBBEEStatusLevelOfContributor c on c.BBBEEStatusLevelOfContributorID = d.BBBEEStatusLevelOfContributorID
		where l.MasterSupplierIdentificationID = SearchResults.MasterSupplierIdentificationID)	  as BBBEELevelOfContribution 


	FROM SearchResults
	WHERE UserID = @InputUserID
		and RowNumber > @RowNumberCurrent
		and RowNumber <= @RowNumberMax
	ORDER BY RowNumber
END
GO

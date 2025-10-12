USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSGetSearchResultsInclNameByCode]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Selects the details for the specified RFQ
-- =============================================
CREATE PROCEDURE [dbo].[FTSGetSearchResultsInclNameByCode]
(
    @CSDRFQCode uniqueidentifier
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
	   [RFQSearchCriteriasID],
	   [RFQID],
	   [CSDRFQCode],
	   [SupplierCommodity],
	   [SupplierLocation],
	   [SelectedSupplierTaxStatus],
	   [SelectedSupplierLocalAddress],
	   [HasValidBankAccount],
	   [HasYouth],
	   [HasDisabled],
	   [HasMilitaryVets],
	   [HasWomen],
	   [HasCooperative],
	   [HasLivingAreaInRTU],
	   [EntTypeEME],
	   [EntTypeQSE],
	   [EntTypeGE],
	   [SelectedBeeStatusLevel],
	   [SelectedBeeStatusLevelDescription],
	   [SelectedPPPFADemographicOperator],
	   [SelectedPPPFACriteria],
	   [ShowHasLivingAreaInRTU],
	   [Ownership51Perc],
       [SelectedAccBodies],
	   [AccPotentiallyEmerging],
	   [SelectedAccOperator]
	FROM
        [RPTRFQSearchCriterias] 
	WHERE
		CSDRFQCode = @CSDRFQCode
        
END
GO

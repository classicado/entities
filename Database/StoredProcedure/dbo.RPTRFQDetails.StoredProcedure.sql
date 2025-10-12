USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTRFQDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Gladwin Shiburi
-- Create date: 05-05-2015
-- Description:	Selects the detail for the Action Log Report.
-- Usage: EXEC [dbo].[RPTRFQ] 3227, NULL, '2015/08/01', '2020/11/02'  adolf.mapadimeng@treasury.gov.za
-- Usage: EXEC [dbo].[RPTRFQ] 3227 
-- =============================================
CREATE PROCEDURE [dbo].[RPTRFQDetails]  
	 @UserID INT = NULL
	 ,@RFQID INT = NULL
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
  
   
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	
	SELECT
       sc.[RFQSearchCriteriasID]
      ,sc.[SupplierCommodity]
      ,sc.[SupplierLocation]
      ,sc.[SelectedLocationType]
      ,sc.[SelectedSupplierTaxStatus]
      ,sc.[SelectedSupplierLocalAddress]
      ,sc.[SelectedSupplierBBBEELevel]
      ,sc.[SelectedRestrictedSupplier]
      ,sc.[CheckedCommodities]
      ,sc.[CheckedLocations]
      ,sc.[HasValidBankAccount]
      ,sc.[HasYouth]
      ,sc.[HasDisabled]
      ,sc.[HasMilitaryVets]
      ,sc.[HasWomen]
      ,sc.[HasCooperative]
      ,sc.[HasLivingAreaInRTU]
      ,sc.[EntTypeEME]
      ,sc.[EntTypeQSE]
      ,sc.[EntTypeGE]
      ,sc.[SelectedBeeStatusLevel]
      ,sc.[SelectedBeeStatusLevelDescription]
      ,sc.[SelectedPPPFADemographicOperator]
      ,sc.[SelectedPPPFACriteria]
      ,sc.[ShowHasLivingAreaInRTU]
      ,sc.[Ownership51Perc]
      ,sc.[SelectedAccBodies]
      ,sc.[AccPotentiallyEmerging]
      ,sc.[SelectedAccOperator]
	  ,r.RFQID as 'RFQID'
	FROM
		[RPTRFQSearchCriterias] sc
		INNER JOIN RFQ r on convert(nvarchar(50),r.CSDRFQCode) = convert(nvarchar(50),sc.RFQCode)
	  
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTSupplierSearchRFQQueryParameters2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Mphoke Mashabela
-- Create date: <20 Sepetemeber 2023>
-- Description:	<Inserted a new column : Ownership51PercNotDesignate >  RPTSupplierSearchRFQQueryParameters2
-- =============================================
-- [dbo].[RPTSupplierSearchRFQQueryParameters2] 'NMNTTESTRFQ16'

CREATE   PROCEDURE [dbo].[RPTSupplierSearchRFQQueryParameters2]

	  @RFQ_Number varchar(50) =NULL
	 --,@UserID INT = NULL
	 --,@RFQID INT = NULL
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
  
   
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number and (Deleted = 0 or Deleted = NULL) )  -- Newly implimented varibale.....

	select @RFQID


DECLARE @SelectedAccBodies varchar(500)
DECLARE @AccPotentiallyEmerging varchar(500)
DECLARE @EnterpriseType varchar(500) = ' '
DECLARE @SelectedAccOperator varchar(500) = (select [SelectedAccOperator] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)
DECLARE @isAccPotentiallyEmerging bit = (select [AccPotentiallyEmerging] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)
DECLARE @SelectedPPPFADemographicOperator varchar(500) = (select [SelectedPPPFADemographicOperator] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)

DECLARE @isEntTypeEME bit = (select [EntTypeEME] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)
DECLARE @isEntTypeQSE bit = (select [EntTypeQSE] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)
DECLARE @isEntTypeGE bit = (select [EntTypeGE] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)

DECLARE @isOwnership51Perc bit = (select [Ownership51Perc] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)
DECLARE @isOwnership51PercAtleast bit = (select [Ownership51PercNotDesignate] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)

DECLARE @SelectedSupplierBBBEELevel varchar(10) = (select [SelectedSupplierBBBEELevel] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)
DECLARE @BBBEELevel varchar(100)

IF @SelectedAccOperator = '1'
   BEGIN
       SET @SelectedAccOperator = 'Operator: AND'
   END
ELSE
   BEGIN
       SET @SelectedAccOperator = 'Operator: OR'
   END


IF @SelectedPPPFADemographicOperator = '1'
   BEGIN
       SET @SelectedPPPFADemographicOperator = 'Operator: AND'
   END
ELSE IF @SelectedPPPFADemographicOperator = '2' 
   BEGIN
       SET @SelectedPPPFADemographicOperator = 'Operator: OR'
   END
ELSE
   BEGIN
       SET @SelectedPPPFADemographicOperator = ' '
   END

IF @isAccPotentiallyEmerging = 1
   BEGIN
       SET @AccPotentiallyEmerging = 'Potentially Emerging'
   END
ELSE
   BEGIN
       SET @AccPotentiallyEmerging = ''
   END

IF @isOwnership51Perc = 1
   BEGIN
       SET @EnterpriseType = @EnterpriseType + 'with atleast 51% owned by black people, '
   END

IF @isEntTypeQSE = 1
   BEGIN
       SET @EnterpriseType = @EnterpriseType + 'QSE, '
   END

IF @isEntTypeEME = 1
   BEGIN
       SET @EnterpriseType = @EnterpriseType + 'EME, '
   END

IF @SelectedSupplierBBBEELevel = ''
   BEGIN
      SET @BBBEELevel = ' '
   END
ELSE
   BEGIN
      SET @BBBEELevel = (select name from MDBBBEEStatusLevelOfContributor where BBBEEStatusLevelOfContributorID = CAST(@SelectedSupplierBBBEELevel AS INT))
   END


DECLARE @selectedStr varchar(500) = (select [SelectedAccBodies] from [SupplierSearchRFQQueryParameters] where RFQID = @RFQID)

  




  --DECLARE @selectedStr varchar(500) = (select [SelectedAccBodies] from [SupplierSearchRFQQueryParameters] where RFQID = 342)

--select @selectedStr;

SET @selectedStr  = replace(@selectedStr, '[','');
SET @selectedStr  = replace(@selectedStr, ']','');
SET @selectedStr  = replace(@selectedStr, '"','');
SET @selectedStr  = replace(@selectedStr, ',','>');

--DECLARE @SelectedAccBodies varchar(500) ;
DECLARE @SelectedAccBodiesFinal varchar(500) = '' ;

IF OBJECT_ID('tempdb..#AccreditationList') IS NOT NULL
begin
     drop table #AccreditationList
end
 
SELECT * INTO #AccreditationList from FnSplit(@selectedStr, '>')    
 
 -- select * from  #AccreditationList
DECLARE @LoopCounter INT = 1, @MaxId INT = (select count(*) from #AccreditationList)   
WHILE(@LoopCounter <= @MaxId)
BEGIN

	IF OBJECT_ID('tempdb..#AccreditationListFinal') IS NOT NULL
	begin
			drop table #AccreditationListFinal
	end


   DECLARE @l varchar(50)
   SELECT @l = Value   FROM #AccreditationList WHERE Id = @LoopCounter
	 
	;with cte as (
	   select s.Value as 'Col',   ss.Value as 'Val'
	   from FnSplit (@l, '_') s
	   left join FnSplit (@l, '_') ss on ss.Id = s.Id+1
	    where s.Id % 2 <> 0 -- Skip rows containing ids
    ) 
	select    Col,Val
		,(
			CASE 
				WHEN  col = 'ACC' THEN (select Name from MDAccreditationBody where AccreditationBodyID = Val)
				WHEN  col = 'GRD' THEN (select [Description] from MDAccreditationGrade where AccreditationGradeID = Val)
				WHEN  col = 'CLS' THEN (select Name from MDAccreditationClass where AccreditationClassID = Val)
				ELSE ''
			END
		) as 'Desc'
		/*,(
			CASE 
				WHEN  col = 'ACC' THEN (
					select p.Name 
					from MDAccreditationBody b
					Inner join MDAccreditationBody p on p.AccreditationBodyID = b.ParentAccreditationBodyID
					where b.AccreditationBodyID = Val 
				) 
				ELSE ''
			END
		) as 'ParentAcc'*/
		INTO #AccreditationListFinal
	 from cte 
  --where Col in ('ACC','CLS')

 DECLARE @ll varchar(50)

 --select * from  #AccreditationListFinal

SET @SelectedAccBodies = (select [Desc] from  #AccreditationListFinal  f where f.Col = 'ACC') 

SET @SelectedAccBodies = @SelectedAccBodies + 
	(case 
		WHEN (select [Desc] from  #AccreditationListFinal  f where f.Col = 'GRD') IS not null 
			THEN ' :  ' +(select [Desc] from  #AccreditationListFinal  f where f.Col = 'GRD')
		ELSE  ''
	END)

SET @SelectedAccBodies = @SelectedAccBodies + 
	(case 
		WHEN (select [Desc] from  #AccreditationListFinal  f where f.Col = 'CLS') IS not null 
			THEN ' :  ' +(select [Desc] from  #AccreditationListFinal  f where f.Col = 'CLS')
		ELSE  ''
	END)	 
 --select @SelectedAccBodies



  SET @SelectedAccBodiesFinal = @SelectedAccBodiesFinal + '; '+ isnull(@SelectedAccBodies,'')  

  SET @LoopCounter  = @LoopCounter  + 1        
END
 
--select @SelectedAccBodiesFinal 
 set  @SelectedAccBodiesFinal = substring(@SelectedAccBodiesFinal,2,len(@SelectedAccBodiesFinal)-1)

 declare @AccreditationDetails varchar(500)


IF @SelectedAccBodiesFinal = ''
   BEGIN
      set @AccreditationDetails = ''
   END
ELSE
   BEGIN
        set @AccreditationDetails = (select @SelectedAccOperator + '  ' + @AccPotentiallyEmerging)
   END




  

/****** Script for SelectTopNRows command from SSMS  ******/
SELECT  [SupplierSearchRFQQueryParametersID]
      ,S.[RFQID]
      ,S.[SupplierName]
      ,S.[SupplierCommodity]
      ,S.[SupplierLocation]
      ,S.[SelectedLocationID]
      ,S.[SelectedLocationType]
      ,S.[SelectedCommodityID]
      ,S.[SelectedCommodityType]
      ,S.[SelectedSupplierID]
      ,S.[SelectedSupplierTaxStatus]
      ,S.[SelectedSupplierLocalAddress]
      ,(select @BBBEELevel)as SelectedSupplierBBBEELevel
      ,S.[SelectedRestrictedSupplier]
      ,S.[CheckedCommodities]
      ,S.[CheckedLocations]
      ,S.[SelectedSortType]
      ,S.[ShowNumberofResults]
      ,S.[ShowFilter]
      ,S.[ShowCommodityFilters]
      ,S.[ShowLocationFilters]
      ,S.[HasValidBankAccount]
      ,S.[HasYouth]
      ,S.[HasDisabled]
      ,S.[HasMilitaryVets]
      ,S.[HasWomen]
      ,S.[HasCooperative]
      ,S.[HasLivingAreaInRTU]
      ,S.[EntTypeEME]
      ,S.[EntTypeQSE]
      ,S.[EntTypeGE]
      ,S.[SelectedBeeStatusLevel]
      ,S.[SelectedBeeStatusLevelDescription]
      ,(select @SelectedPPPFADemographicOperator) as 'SelectedPPPFADemographicOperator' --S.[SelectedPPPFADemographicOperator]
      ,S.[SelectedPPPFACriteria]
      ,S.[ShowHasLivingAreaInRTU]
      ,S.[SearchClick]
      ,S.[Ownership51Perc]
      ,(select @SelectedAccBodiesFinal) as 'SelectedAccBodies'
      ,S.[AccPotentiallyEmerging]
      ,S.[SelectedAccOperator]
      ,S.[UserSearchResultsLimit]
	  ,(select @AccreditationDetails) as 'AccreditationDetails'
	  ,(select @EnterpriseType) as 'Enterprise Type'
	  ,S.SelectedSupplierLocalPreferredAddress
	  ,S.Ownership51PercNotDesignate
	  ,CASE
        WHEN ISNULL(S.Ownership51Perc, 0) = 0 AND ISNULL(S.Ownership51PercNotDesignate, 0) = 0 AND 
             (ISNULL(S.HasYouth, 0) = 1 OR ISNULL(S.HasCooperative, 0) = 1 OR ISNULL(S.HasDisabled, 0) = 1 OR 
              ISNULL(S.HasLivingAreaInRTU, 0) = 1 OR ISNULL(S.HasMilitaryVets, 0) = 1 OR ISNULL(S.HasWomen, 0) = 1)
          THEN 'With ownership'
        WHEN ISNULL(S.Ownership51Perc, 0) = 1 AND ISNULL(S.Ownership51PercNotDesignate, 0) = 0
          THEN 'With at least 51% black ownership'
        WHEN ISNULL(S.Ownership51Perc, 0) = 0 AND ISNULL(S.Ownership51PercNotDesignate, 0) = 1
          THEN 'With at least 51% ownership'
        ELSE 'OoS specific'
      END AS ProcurementGoals
  FROM  [SupplierSearchRFQQueryParameters] S
  WHERE RFQID = @RFQID

END
GO

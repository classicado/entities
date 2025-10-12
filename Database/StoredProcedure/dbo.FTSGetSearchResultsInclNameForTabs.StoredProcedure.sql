USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[FTSGetSearchResultsInclNameForTabs]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:           Japie Teunissen
-- Create date: 2016-02-15
-- Description:      Get search results based on commodity and location params
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'v', 'cardiov','Ekurhuleni' -- tests a very specialised commodity with name and location
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov','Ekurhuleni','true','2' -- tests a very specialised commodity with name and location and sort order
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov','Ekurhuleni','false','8' -- tests a very specialised commodity with name and location and sort order
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'accenture', 'management','centurion' -- tests a more general commodity with name and location
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'acc', 'office','pretoria'
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'acc', 'office supply','mor'
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'vir', '','pretoria'
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'appe',''
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'acce', '',''
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'casme', '','' -- tests a tradingname
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'aloe', 'clean','mpu' -- tests a supplier with no location selected and pw and nw is null
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'kash', '','' -- tests without preferred contact
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'anok', '','' -- tests without preferred contact

-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'acc', '','south africa' -- tests south africa - must have something on commodity to search on
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', '','mayville', 'false',13 -- test search on locality only
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'INTEGRATED DEVELOPMENT', '','vv'  -- shows that locality doesn't influence negatively if not hit
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] 'INTEGRATED DEVELOPMENT', '','seshego' -- shows that hit on address just adds to relevance
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', '','seshego', 'true','1' -- shows that hit on address just adds to relevance
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'office','gauteng'
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','mpumalanga'

-- Usage:     
/*     
declare @ExtResultsFound bit 
EXEC dbo.[FTSGetSearchResultsInclName] '', '','',@ResultsFound=@ExtResultsFound OUTPUT
--SELECT @ExtResultsFound
*/
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','' -- hits on boot l1 and l4
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'gas','' -- no hit on gas
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel','' -- hits on travel l3
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'constr','' -- hits on construction l2
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'pro','' -- hits on product and professional l1 l3 l4
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'c','' -- hits on all sorts of words with c

-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', '','mos' -- no location hit
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', '','ts' -- hits on tshwane location
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', '','mang' -- hits on mangaung address
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', '','gau' -- hits on gau address and nw
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', '','cape' -- hits on nw
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', '','sabi' -- hits on nw for l2, loc l4

-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','sabi' -- hits comm, nw and loc l4 higher
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','' -- hits comm, nw and loc l4 higher
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','pater' -- hits comm, nw and loc l4 higher
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','centu' -- hits comm, nw and loc l1 higher
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel','' -- hits comm l3
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel','cent' -- hits comm l3 -- location has no difference being there or not because hits on comm and loc
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel','sabi' -- hits comm l3 -- location has no difference being there or not because hits on comm and loc

-- ALL COMBINATIONS BASED ON JT SAMPLE DATA SET
-- THIS SET ARE SCENARIO WHERE COMM AND LOC ARE RETURNED SEPERATELY AND THE COMBINATION OF THE TWO ARE NOT TAKEN INTO ACCOUNT
-- FOR THIS SET TO WORK THE VARIOUS IF CONDITIONS AT THE FINAL INSERTS NEEDS TO BE REMOVED, OR SELECT STATEMENTS BEHIND EACH INSERT
-- THE IF CONDITIONS EXCUTES THE APPOPRAITE SET BECUASE WHEN COMM AND LOC PASSED IN, ONLY COMMGROUPS THAT HIT BOTH SHOULD BE RETURNED SO MOST BELOW WOULDN'T RETURN RESULTS
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','' -- nothing
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','d','p','m','c','s' -- nothing
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','42','','','','' -- district
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','9','','','' -- province
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','176','','' -- mun
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','11390','' -- city
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','9424' -- Karoo Hoogland NU l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','14198' -- la lucia nwid l2 locid l4
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','1275' -- nwid l2 pwid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','65' --   locid l1 nwid l2 pwid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','9','','','','','1' --       locid l1 nwid l2 pwid 
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'pofa','','','','','','','','','','','','' -- nw word l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'la lucia','','','','','','','','','','','','' --       locword l4 nwword l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'somerset','','','','','','','','','','','','' -- nword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'paternos','','','','','','','','','','','','' --       locword l1 nwword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'kimberl','','','','','','','','','','','','9708' -- nwword and id l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabi','','','','','','','','','','','','9708' -- nwword and id l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'la lucia','','','','','','','','','','','','14198' --     locword and id l4 nwword and id l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'somerset','','','','','','','','','','','','1454' --nword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'paternos','','','','','','','','','','','','65' --       locwordandid l1 nwwordandid l2 pwwordandid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','' -- nothing
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13283' --  commid
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','1413','' --  classid
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','234','','' --  familyid
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','32','','','' --  segmentid
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13283','','','','','','9424' --commidl4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','9424' --commidl4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13283','','','','','','14198' -- commid l4 locid l4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13283','','','','','','1275' -- commid l4 pwid l3 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13283','','','','','','65' -- commid l4 locid l1 pwid l3 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'kimberl','','','','','','13283','','','','','','' -- commid l4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'durban','','','','','','13283','','','','','','' -- commid l4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'la lucia','','','','','','13283','','','','','','' -- commid l4 locword l4 nw l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'somerset','','','','','','13283','','','','','','' -- commid l4 nwword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'cape','','','','','','13283','','','','','','' -- commid l4 locword l1 nwword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'kimberl','','','','','','13283','','','','','','9708' -- commid l4 nwword and id l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'la lucia','','','','','','13283','','','','','','14198' -- commid l4 locword and id l4 nwwordandid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'somerset','','','','','','13283','','','','','','1454' -- commid l4 nwwordandid l2 pwwordandid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'paternos','','','','','','13283','','','','','','65' --      commid l4 locwordandid l1 nwwordandid l2 pwwordandid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','' -- commword l4
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','','','','','','','9424' -- commword l4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','','','','','','','14198' -- commword l4 locid l4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','','','','','','','1275' -- commword l4 nwid l2 pwid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','','','','','','','65' -- commword l4 locid l1 nwid l2 pwid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'pofa','','','','','','','','','','','','' -- commword l4 nw word l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'la lucia','','','','','','','','','','','','' -- commword l4 locword l4 nwword l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'somerset','','','','','','','','','','','','' --commword l4 nword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'paternos','','','','','','','','','','','','' -- commword l4 locword l1 nwword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'kimberl','','','','','','','','','','','','9708' -- commword l4 nwword and id l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'la lucia','','','','','','','','','','','','14198' -- commword l4 locword and id l4 nwword and id l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'somerset','','','','','','','','','','','','1454' --commword l4 nword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'paternos','','','','','','','','','','','','65' -- commword l4  locwordandid l1 nwwordandid l2 pwwordandid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','13283' -- commword and id l4
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'office', '','','','','','','13283' -- commword and id l4
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','13283','','','','','','9424' --commwandidl4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','13283','','','','','','14198' -- commwandid l4 locid l4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','13283','','','','','','1275' -- commwandid l4 pwid l3 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','13283','','','','','','65' -- commwandid l4 locid l1 pwid l3 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'kimberl','','','','','','13283','','','','','','' -- commwandid l4 l4 nwid l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'la lucia','','','','','','13283','','','','','','' -- commwandid l4 locword l4 nwword l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'somerset','','','','','','13283','','','','','','' -- commwandid l4 nword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'paternos','','','','','','13283','','','','','','' -- commwandid l4 locword l1 nwword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'kimberle','','','','','','13283','','','','','','9708' -- commwandid l4 nwword and id l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'la lucia','','','','','','13283','','','','','','14198' -- commwandid l4 locword and id l4 nwword and id l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'somerset','','','','','','13283','','','','','','1454' --  commwandid l4 nword l2 pwword l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'paternos','','','','','','13283','','','','','','65' -- commwandid l4 locwordandid l1 nwwordandid l2 pwwordandid l3

-- SET BASED ONLY ON SAMPLE DATA SET AND PHRASES
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'centurion' -- l1 location, l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'paterno' -- l1 location, l2 nw, l3 pw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'karoo' -- l2 nw, l3 pw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'kimberl' -- l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabie' -- l2 nw, l4 loc
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'la lucia' -- l2 nw, l4 loc
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'durban cen' -- l2 nw, l4 loc
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'bela' -- l2 nw, l5 loc

-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'mens boot', '' -- l1 l4
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '' -- l4
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'comic', '' -- l4
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'restaurant', '' -- l5
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'fishing', '' -- l5

-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'fishing', 'centurion' -- none
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'comic', 'sabi' -- none

-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'comic', 'centurion' -- none
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot', 'centurion' -- l1
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'fishing', 'paterno' -- l1
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'comic', 'la lucia' -- l4 loc
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'durban cen' -- l4 loc
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel', 'bela' -- l5 loc

-- 16s 5000
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','65',0,0,1,6,0,1,0

-- 12s 5k
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel', 'bela' -- l5 loc
-- 11s 5k
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel', 'bela', '','','','','','','','','','','','',0,0,0,null,0,1,0

-- 5s 2282
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'kimberl','','','','','','13283','','','','','','',1,0,1,null,1,0,1

-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','',@InputUserID=99999,@InputCacheForPaging=1
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclNam1] '', 'a','',@InputUserID=99999,@InputCacheForPaging=1
-- exec FTSGetSearchResultsInclNam1 @InputSupplierName='',@InputCommoditySearchPhrase='boot',@InputLocationSearchPhrase='',@InputUserID=99999--,@InputCacheForPaging=1

-- =============================================
CREATE   PROCEDURE [dbo].[FTSGetSearchResultsInclNameForTabs]
(
    @InputSupplierName VARCHAR(200) --1
       ,@InputCommoditySearchPhrase VARCHAR(300) --2
       ,@InputLocationSearchPhrase VARCHAR(300) --3
       ,@InputSortOrder BIT = NULL --4
       ,@InputSortField VARCHAR(2) = NULL --5
       ,@InputSegmentID VARCHAR(100) = NULL --6
       ,@InputFamilyID VARCHAR(100) = NULL --7
       ,@InputClassID VARCHAR(100) = NULL --8
       ,@InputCommodityID VARCHAR(100) = NULL --9
       ,@InputSupplierNameID VARCHAR(100) = NULL --10
       ,@InputDistrictID VARCHAR(100) = NULL --11
       ,@InputProvinceID VARCHAR(100) = NULL --12
       ,@InputMunicipalityID VARCHAR(100) = NULL --13
       ,@InputCityID VARCHAR(100) = NULL --14
       ,@InputSuburbID VARCHAR(100) = NULL --15
       ,@InputSupplierTaxStatus BIT = NULL --16
       ,@InputSupplierLocalAddress BIT = NULL --17
       ,@InputSupplierLocalPreferredAddress BIT = NULL --17
       ,@InputSupplierBBBEELevel VARCHAR(100) = NULL --18
       ,@InputRestrictedSupplier BIT = 'false' --19
       ,@InputActiveSupplier BIT = NULL --20
       ,@InputInBusinessSupplier BIT = NULL --21
       ,@InputValueAddingSupplier BIT = 0--22
       ,@InputBlackOwnership BIT = 0--23
       ,@InputBlackWomanOwnership BIT = 0--24
       ,@InputLevelContribution INT = NULL--25
       ,@InputHasMilitaryVets BIT = 0--26
       ,@InputHasDisability BIT = 0--27
       ,@InputHasYouth BIT = 0--28
       ,@InputHasValidBank BIT = 0 --29  
       ,@InputDemographicOperator VARCHAR(10) = NULL --30
       ,@InputHasWomen BIT = 0--31
       ,@InputEntTypeEME BIT = 0 --32
       ,@InputEntTypeQSE BIT = 0 --33
       ,@InputEntTypeGE BIT = 0 --34
       ,@InputFormedCooperative BIT = 0 --35
       ,@InputLivingAreaRTU BIT = 0 --36
	   ,@InputOwnership51Perc BIT = 0 --37
	   ,@InputAccreditationBodyList VARCHAR(500) = NULL --38
	   ,@InputAccreditationOperator VARCHAR(10) = NULL --39
	   ,@InputAccreditationClassGrade VARCHAR(500) = NULL --40
	   ,@InputAccreditationPotentiallyEmerging BIT = NULL --41
	   ,@InputCacheForPaging BIT = NULL --42
	   ,@InputUserID INT = NULL--43
	   ,@UserSearchResultsLimit INT = 0
	   ,@RFQID INT = 0

		,@ExcludeSuppliersInvited  BIT = NULL
		,@ExcludeSuppliersAwarded  BIT = NULL
		,@ExcludeSuppliersIssuedAPurchaseOrder  BIT = NULL
		,@ExcludeSuppliersSelectedPeriod  VARCHAR(20) = NULL
		,@ExcludeSuppliersInvitedByThisOoSID  INT = 0	   
		,@SupplierNumber varchar(100) = ''
		,@InputOwnership51PercAtleast BIT = 0 -- Abram Mmako story number:7618
) 
AS
BEGIN
SET NOCOUNT ON;
        SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

        print @InputSupplierLocalAddress

        --Set search max result count
        DECLARE @LocalMaxResults int
		DECLARE @LocalPageSize INT = null
        SELECT @LocalMaxResults = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='SEARCH_MAX_RESULTS'
		
		IF ISNULl(@InputCacheForPaging,0) <> 0 OR @InputCacheForPaging <> ''
			BEGIN
				SELECT @LocalMaxResults = COUNT(MasterSupplierIdentificationID) from MasterSupplierIdentification
				SELECT @LocalPageSize = sc.[Value] FROM [dbo].[SystemConfiguration] sc WHERE [Key]='SEARCH_PAGE_SIZE' --and ConfigBuild='Debug-dev'
			END

		 IF @UserSearchResultsLimit <> 0
			BEGIN 
				SELECT @LocalMaxResults = @UserSearchResultsLimit
			END 
			--select @LocalPageSize

		 IF @SupplierNumber <> '' AND @UserSearchResultsLimit = 5000
			BEGIN 
				SELECT @LocalMaxResults = 100000
			END 


        print @LocalMaxResults

        --Set local tax and address var
        DECLARE @LocalTax AS BIT
        DECLARE @LocalAddress AS BIT
        DECLARE @LocalPreferredAddress AS BIT
		DECLARE @LocalAccreditation AS BIT
		DECLARE @LocalAccreditationClassGrade AS BIT
		DECLARE @LocalAccreditationPotentiallyEmerging AS BIT
		DECLARE @LocalAccreditationOperator AS VARCHAR(3)
		DECLARE @LocalCacheForPaging BIT
		DECLARE @LocalUserID INT

        --if blank or null set to false, else to input
        IF @InputSupplierTaxStatus IS NULL OR ltrim(rtrim(@InputSupplierTaxStatus)) = ''
    SELECT
            @LocalTax = 'false'
ELSE
    SELECT
            @LocalTax = @InputSupplierTaxStatus
              
        --if blank or null set to false, else to input
        IF @InputSupplierLocalAddress IS NULL OR ltrim(rtrim(@InputSupplierLocalAddress)) = ''
    SELECT
            @LocalAddress = 'false'
ELSE
    SELECT
            @LocalAddress = @InputSupplierLocalAddress


 
         --if blank or null set to false, else to input
         IF @InputSupplierLocalPreferredAddress IS NULL OR ltrim(rtrim(@InputSupplierLocalPreferredAddress)) = ''
     SELECT
             @LocalPreferredAddress = 'false'
 ELSE
     SELECT
             @LocalPreferredAddress = @InputSupplierLocalPreferredAddress
  

        --if blank or null set to false, else to input
        IF @InputAccreditationBodyList IS NULL OR ltrim(rtrim(@InputAccreditationBodyList)) = ''
    SELECT
            @LocalAccreditation = 'false'
ELSE
    SELECT
            @LocalAccreditation = 'true'

        --if blank or null set to false, else to input
        IF @InputAccreditationClassGrade IS NULL OR ltrim(rtrim(@InputAccreditationClassGrade)) = ''
    SELECT
            @LocalAccreditationClassGrade = 'false'
ELSE
    SELECT
            @LocalAccreditationClassGrade = 'true'

        --if blank or null set to false, else to input
        IF @InputAccreditationPotentiallyEmerging IS NULL OR ltrim(rtrim(@InputAccreditationPotentiallyEmerging)) = '' OR ltrim(rtrim(@InputAccreditationPotentiallyEmerging)) = 0
    SELECT
            @LocalAccreditationPotentiallyEmerging = 'false'
ELSE
    SELECT
            @LocalAccreditationPotentiallyEmerging = 'true'

--if blank or null set to false, else to input
        IF @InputUserID IS NULL OR ltrim(rtrim(@InputUserID)) = ''
			BEGIN
				;
				THROW 51001, 'Search: UserID must be populated.', 1
			END
		ELSE
			SELECT @LocalUserID = @InputUserID

		--delete rows from table for user
		DELETE SearchResults
		WHERE UserID=@LocalUserID


        --Split the accreditation body IDs
DECLARE @AccreditationBodyIDs TableType
IF @InputAccreditationBodyList != '' OR @InputAccreditationBodyList IS NOT NULL
    BEGIN
        --PRINT 'x'
        INSERT INTO @AccreditationBodyIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputAccreditationBodyList, ',')
    END

        --Split the accreditation class / grade
DECLARE @AccreditationClassGradeIDs TableType
IF @InputAccreditationClassGrade != '' OR @InputAccreditationClassGrade IS NOT NULL
    BEGIN
        --PRINT 'x'
        INSERT INTO @AccreditationClassGradeIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputAccreditationClassGrade, ',')
    END

	--select * from @AccreditationClassGradeIDs

	--Get no of accred params passed in
	declare @NoAccreditationBodies int
	select @NoAccreditationBodies=count(*) from @AccreditationBodyIDs

	--Get no of class/grade params passed in
	declare @NoAccreditationClassGrade int
	select @NoAccreditationClassGrade=count(*) from @AccreditationClassGradeIDs

	   --Set accreditations operator
        IF @InputAccreditationOperator IS NULL OR ltrim(rtrim(@InputAccreditationOperator)) = '' SELECT @LocalAccreditationOperator = NULL
		ELSE IF @InputAccreditationOperator = 'OR' SELECT @LocalAccreditationOperator = 'OR'
		ELSE IF @InputAccreditationOperator = 'AND' SELECT @LocalAccreditationOperator = 'AND'

print 'op ' + cast(@LocalAccreditationOperator as varchar(50))
print 'list ' + cast(@LocalAccreditation as varchar(50))
print 'no of ' + cast(@NoAccreditationBodies as varchar(50))

        --print 'tax ' + cast(@LocalTax as varchar(10))
        --print 'addr ' + cast(@LocalAddress as varchar(10))

        --Set local tax and address var
        DECLARE @LocalRestricted AS BIT
        DECLARE @LocalActive AS BIT
        DECLARE @LocalInBusiness AS BIT

        --if blank or null set to false, else to input
        IF @InputRestrictedSupplier IS NULL OR ltrim(rtrim(@InputRestrictedSupplier)) = ''
    SELECT
            @LocalRestricted = 'true'
ELSE
    SELECT
            @LocalRestricted = @InputRestrictedSupplier
              
        --if blank or null set to false, else to input
        IF @InputActiveSupplier IS NULL OR ltrim(rtrim(@InputActiveSupplier)) = ''
    SELECT
            @LocalActive = 'true'
ELSE
    SELECT
            @LocalActive = @InputActiveSupplier

        --if blank or null set to false, else to input
        IF @InputInBusinessSupplier IS NULL OR ltrim(rtrim(@InputInBusinessSupplier)) = ''
    SELECT
            @LocalInBusiness = 'true'
ELSE
    SELECT
            @LocalInBusiness = @InputInBusinessSupplier


        --print 'active ' + cast(@LocalActive as varchar(10))
        --print 'inbus ' + cast(@LocalInBusiness as varchar(10))
        --print 'not restr ' + cast(@LocalRestricted as varchar(10))

        --default desc relevance
DECLARE @LocalSortOrder AS BIT
DECLARE @LocalSortField AS VARCHAR(2)

IF @InputSortOrder IS NULL OR @InputSortOrder = ''
    SELECT
            @LocalSortOrder = 'true'
ELSE
    SELECT
            @LocalSortOrder = @InputSortOrder

IF @InputSortField IS NULL OR @InputSortField = ''
    SELECT
            @LocalSortField = '0'
ELSE
    SELECT
            @LocalSortField = @InputSortField

IF @InputSortField IS NULL
    SELECT
            @LocalSortField = '0'
ELSE
    IF @InputSortField = ''
        SELECT
                @LocalSortField = '0'
    ELSE
        SELECT
                @LocalSortField = @InputSortField

IF @InputSortOrder IS NULL
    SELECT
            @LocalSortOrder = 'true'
ELSE
    IF @InputSortOrder = ''
        SELECT
                @LocalSortOrder = 'true'
    ELSE
        SELECT
                @LocalSortOrder = @InputSortOrder
              
        --SELECT @LocalSortField = @InputSortField

        --IF @InputSortOrder IS NULL PRINT 'sort is null'
        --IF @InputSortOrder = '' PRINT 'sort is blank'
        --IF @InputSortField IS NULL PRINT 'field is null'
        --IF @InputSortField = '' PRINT 'field is blank'

        --PRINT @LocalSortField
        --PRINT @LocalSortOrder

-----------------------------------------------------------------Declarations
DECLARE
    @LocalSupplierName AS VARCHAR(600)
    ,@LocalCommoditySearchPhrase AS VARCHAR(600)
    ,@LocalLocationSearchPhrase AS VARCHAR(600)

--SELECT
--        @LocalSupplierName = '"' + @InputSupplierName + '*"'
--SELECT
--        @LocalSupplierName = REPLACE(@LocalSupplierName, ' ', '*" and "')
SELECT
        @LocalSupplierName = LTRIM(RTRIM(@InputSupplierName))
		--PRINT @LocalSupplierName

SELECT
        @LocalCommoditySearchPhrase = '"' + LTRIM(RTRIM(@InputCommoditySearchPhrase)) + '*"'
SELECT
        @LocalCommoditySearchPhrase = REPLACE(@LocalCommoditySearchPhrase, ' ', '*" and "')

SELECT
        @LocalLocationSearchPhrase = '"' + LTRIM(RTRIM(@InputLocationSearchPhrase)) + '*"'
SELECT
        @LocalLocationSearchPhrase = REPLACE(@LocalLocationSearchPhrase, ' ', '*" and "')

        DECLARE @UsePPPFAFilters AS BIT

        IF --(                                                        --Changed by Abram -- Story number:7618
                    --(@InputEntTypeEME = 1 OR @InputEntTypeQSE = 1)  --Changed by Abram -- Story number:7618 
                    --AND (@InputDemographicOperator IS NOT NULL AND (@InputDemographicOperator = 'AND' OR @InputDemographicOperator = 'OR')) --Changed by Abram -- Story number:7618
                   -- AND    --Changed by Abram -- Story number:7618
					(
                                    -- At least one of the filters should be on to search on onwership >= 51%
                                    @InputHasWomen = 1 
                                    OR @InputHasYouth = 1
                                    OR @InputHasDisability = 1
                                    OR @InputHasMilitaryVets = 1
                                    OR @InputFormedCooperative = 1
                                    OR @InputLivingAreaRTU = 1
                                    OR @InputOwnership51Perc = 1
                                    OR @InputOwnership51PercAtleast = 1
                    )
                --) --Changed by Abram -- Story number:7618
        BEGIN
                SET @UsePPPFAFilters = 1
        END
        ELSE
        BEGIN
                SET @UsePPPFAFilters = 0
        END
        print @UsePPPFAFilters
-----------------------------------------------------------------------------------get the groups that hit on commodity
IF OBJECT_ID('tempdb..#CommoditySearchResult') IS NOT NULL
    DROP TABLE #CommoditySearchResult;

CREATE TABLE #CommoditySearchResult
    (
    --    MasterSupplierIdentificationID INT  NULL
    --,SupplierNumber VARCHAR(11)  NULL
    --,LegalName VARCHAR(200)  NULL
    --,TradingName VARCHAR(200) NULL
    --,SupplierCommGroupID INT  NULL
       CommodityID INT NULL
    )
                                  
        --Split the segment IDs
IF @InputSegmentID != '' OR @InputSegmentID IS NOT NULL
    BEGIN
        --PRINT 'x'
        DECLARE @SegmentIDs TableType
        INSERT INTO @SegmentIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputSegmentID, ',')
    END

        --Split the family IDs
IF @InputFamilyID != '' OR @InputFamilyID IS NOT NULL
    BEGIN
        --PRINT 'y'
        DECLARE @FamilyIDs TableType
        INSERT INTO @FamilyIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputFamilyID, ',')
    END

        --Split the class IDs
IF @InputClassID != '' OR @InputClassID IS NOT NULL
    BEGIN
        --PRINT 'y'
        DECLARE @ClassIDs TableType
        INSERT INTO @ClassIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputClassID, ',')
    END

        --Split the commodity IDs
IF @InputCommodityID != '' OR @InputCommodityID IS NOT NULL
    BEGIN
        --PRINT 'y'
        DECLARE @CommodityIDs TableType
        INSERT INTO @CommodityIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputCommodityID, ',')
    END

        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','false','8','30' -- 20 rows -- segment filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','false','8','21' --148 rows -- segment filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','false','8','30,21' -- 162 rows -- segment filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','false','8','' -- 162 rows -- no segment filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng',null,null,'' -- 162 rows  -- no segment filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','210,153,146,144,136' -- 162 rows -- family filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','210,153,146,144' -- 152 rows -- family filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','210,153,146' -- 141 rows -- family filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','210,153' -- 113 rows -- family filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','210' -- 20 rows -- family filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','','1312' -- 12 rows -- class filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','','1027' -- 92 rows -- class filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','','1027,1312' -- 98 rows -- class filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','','','12404' -- 13 rows -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] 'vik', 'cardiov', 'gauteng','','','','','','9818' -- 92 rows -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot', '','','','','','','13282' -- 99 rows -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13282' -- l1 and l4 -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13282,16852' -- l1 and l4 and l3 -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13282,16852,15541' -- l1 and l4 and l3 and l2 -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','1413','' -- l1 and l4 -- class filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','1413,1928','' -- l1 and l4 and l3 -- class filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','234','','' -- l1 and l4 -- family filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','234,333','','' -- l1 and l4 and l3 -- family filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','32','','','' -- l1 and l4 -- class filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','32,51','','','' -- l1 and l4 and l3 -- class filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','' -- hits on boot l1 and l4        

        --IF LTRIM(RTRIM(@InputCommoditySearchPhrase)) = '' PRINT 'hello'
        --PRINT @InputCommoditySearchPhrase
        --print @LocalCommoditySearchPhrase

-------------------------get the groups that hit on commodity - search only on phrase



        IF LTRIM(RTRIM(@InputCommoditySearchPhrase)) != '' AND @InputCommoditySearchPhrase IS NOT NULL
                AND ( @InputSegmentID = '' OR @InputSegmentID IS NULL ) 
                AND ( @InputfamilyID = '' OR @InputfamilyID IS NULL ) 
                AND ( @InputClassID = '' OR @InputClassID IS NULL ) 
                AND ( @InputCommodityID = '' OR @InputCommodityID IS NULL )
    BEGIN
		PRINT 'com phrase'
        --PRINT 'x' + @InputCommoditySearchPhrase + 'x'
        INSERT INTO #CommoditySearchResult
                SELECT --DISTINCT comm phrase
                                                --NULL MasterSupplierIdentificationID   
                                                --,NULL SupplierNumber 
                                                --,NULL LegalName
                                                --,NULL TradingName 
                                                --,NULL SupplierCommGroupID 
                                                FT_TBL.CommodityID
                        --,MAX(KEY_TBL.RANK) CommodityRelevance -- many comm that hit, so max on supplier and comm group
                    FROM
                        CONTAINSTABLE([vFTSMDCommodityXML], ( [CommodityFullName] ), @LocalCommoditySearchPhrase) AS KEY_TBL
                        INNER JOIN [vFTSMDCommodityXML] AS FT_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY]
                    GROUP BY
                        FT_TBL.CommodityID
					OPTION(RECOMPILE)
                --select count(*) from #CommoditySearchResult
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','' -- hits on boot l1 and l4
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'gas','' -- no hit on gas
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel','' -- hits on travel l3
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'constr','' -- hits on construction l2
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'pro','' -- hits on product and professional l1 l3 l4
-- Usage:            EXEC dbo.[FTSGetSearchResultsInclName] '', 'c','' -- hits on all sorts of words with c l1-4

    END

-------------------------get the groups that hit on commodity - search on phrase and comm ids
--EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','' 
IF LTRIM(RTRIM(@InputCommoditySearchPhrase)) != '' AND @InputCommoditySearchPhrase IS NOT NULL 
                --AND (( @InputSegmentID != '' and @InputSegmentID IS NOT NULL ) 
                --or ( @InputfamilyID != '' and @InputfamilyID IS NOT NULL ) 
                --or ( @InputClassID != '' and @InputClassID IS NOT NULL ) 
                and ( @InputCommodityID != '' and @InputCommodityID IS NOT NULL )
    BEGIN
PRINT 'comm phrase ids'
        INSERT INTO #CommoditySearchResult
                SELECT 
                                                --NULL MasterSupplierIdentificationID   
                                                --,NULL SupplierNumber 
                                                --,NULL LegalName
                                                --,NULL TradingName 
                                                --,NULL SupplierCommGroupID 
                                                FT_TBL.CommodityID
                    FROM
                        CONTAINSTABLE([vFTSMDCommodityXML], ( [CommodityFullName] ), @LocalCommoditySearchPhrase) AS KEY_TBL
                        INNER JOIN [vFTSMDCommodityXML] AS FT_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY] 
                                                --AND NOT EXISTS ( SELECT
--                                                                                                1
--                                                                                                FROM
--                                                                                                #CommoditySearchResult
--                                                                                                WHERE
--                                                                                                MasterSupplierIdentificationID = FT_TBL.MasterSupplierIdentificationID )
                    WHERE
    --                       ( ( ( @InputSegmentID != '' OR @InputSegmentID IS NOT NULL ) AND ( FT_TBL.[SegmentID] IN (SELECT IDs FROM @SegmentIDs ) ) ) OR ( @InputSegmentID = '' OR @InputSegmentID IS  NULL ) ) 
                                                        --and ( ( ( @InputFamilyID != '' OR @InputFamilyID IS NOT NULL ) AND ( FT_TBL.[FamilyID] IN ( SELECT IDs FROM @FamilyIDs ) ) ) OR ( @InputFamilyID = '' OR @InputFamilyID IS  NULL ) ) 
                                                        --and ( ( ( @InputClassID != '' OR @InputClassID IS NOT NULL ) AND ( FT_TBL.[ClassID] IN (  SELECT IDs FROM @ClassIDs ) ) ) OR ( @InputClassID = '' OR @InputClassID IS  NULL ) ) 
                                                        --and 
                                                        ( ( ( @InputCommodityID != '' OR @InputCommodityID IS NOT NULL ) AND ( FT_TBL.[CommodityID] IN (SELECT   IDs FROM  @CommodityIDs ) ) ) OR ( @InputCommodityID = '' OR @InputCommodityID IS  NULL ) )
                    GROUP BY
                        FT_TBL.CommodityID
					OPTION(RECOMPILE)
        --select * from #CommoditySearchResult

    END

-------------------------get the groups that hit on commodity - search on phrase and class ids

IF LTRIM(RTRIM(@InputCommoditySearchPhrase)) != '' AND @InputCommoditySearchPhrase IS NOT NULL 
                and ( @InputClassID != '' and @InputClassID IS NOT NULL ) 
    BEGIN
PRINT 'comm phrase ids'
        INSERT INTO #CommoditySearchResult
                SELECT --DISTINCT comm phrase ids
                        --NULL MasterSupplierIdentificationID   
                        --                        ,NULL SupplierNumber 
                        --                        ,NULL LegalName
                        --                        ,NULL TradingName 
                        --                        ,NULL SupplierCommGroupID 
                                                FT_TBL.CommodityID
                    FROM
                        CONTAINSTABLE([vFTSMDCommodityXML], ( [CommodityFullName] ), @LocalCommoditySearchPhrase) AS KEY_TBL
                        INNER JOIN [vFTSMDCommodityXML] AS FT_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY] 
                                                --AND NOT EXISTS ( SELECT
--                                                                                                1
--                                                                                                FROM
--                                                                                                #CommoditySearchResult
--                                                                                                WHERE
--                                                                                                MasterSupplierIdentificationID = FT_TBL.MasterSupplierIdentificationID )
                    WHERE
                        ( ( ( @InputClassID != '' OR @InputClassID IS NOT NULL ) AND ( FT_TBL.[CommodityClassID] IN (  SELECT IDs FROM @ClassIDs ) ) ) OR ( @InputClassID = '' OR @InputClassID IS  NULL ) ) 
                                                              
                    GROUP BY
                        FT_TBL.CommodityID
					OPTION(RECOMPILE)
        --select * from #CommoditySearchResult

    END

-------------------------get the groups that hit on commodity - search on phrase and comm ids

IF LTRIM(RTRIM(@InputCommoditySearchPhrase)) != '' AND @InputCommoditySearchPhrase IS NOT NULL 
                and ( @InputfamilyID != '' and @InputfamilyID IS NOT NULL ) 
    BEGIN
PRINT 'comm phrase ids'
        INSERT INTO #CommoditySearchResult
                SELECT --DISTINCT comm phrase ids
                        --NULL MasterSupplierIdentificationID   
                        --                        ,NULL SupplierNumber 
                        --                        ,NULL LegalName
                        --                        ,NULL TradingName 
                        --                        ,NULL SupplierCommGroupID 
                                                FT_TBL.CommodityID
                    FROM
                        CONTAINSTABLE([vFTSMDCommodityXML], ( [CommodityFullName] ), @LocalCommoditySearchPhrase) AS KEY_TBL
                        INNER JOIN [vFTSMDCommodityXML] AS FT_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY] 
                                                --AND NOT EXISTS ( SELECT
--                                                                                                1
--                                                                                                FROM
--                                                                                                #CommoditySearchResult
--                                                                                                WHERE
--                                                                                                MasterSupplierIdentificationID = FT_TBL.MasterSupplierIdentificationID )
                    WHERE
                        ( ( ( @InputFamilyID != '' OR @InputFamilyID IS NOT NULL ) AND ( FT_TBL.[CommodityFamilyID] IN ( SELECT IDs FROM @FamilyIDs ) ) ) OR ( @InputFamilyID = '' OR @InputFamilyID IS  NULL ) ) 
                    GROUP BY
                        FT_TBL.CommodityID
					OPTION(RECOMPILE)
        --select * from #CommoditySearchResult

    END

-------------------------get the groups that hit on commodity - search on phrase and comm ids

IF LTRIM(RTRIM(@InputCommoditySearchPhrase)) != '' AND @InputCommoditySearchPhrase IS NOT NULL 
                AND ( @InputSegmentID != '' and @InputSegmentID IS NOT NULL ) 
    BEGIN
PRINT 'comm phrase ids'
        INSERT INTO #CommoditySearchResult
                SELECT --DISTINCT comm phrase ids
                        --NULL MasterSupplierIdentificationID   
                        --                        ,NULL SupplierNumber 
                        --                        ,NULL LegalName
                        --                        ,NULL TradingName 
                        --                        ,NULL SupplierCommGroupID 
                                                FT_TBL.CommodityID
                    FROM
                        CONTAINSTABLE([vFTSMDCommodityXML], ( [CommodityFullName] ), @LocalCommoditySearchPhrase) AS KEY_TBL
                        INNER JOIN [vFTSMDCommodityXML] AS FT_TBL ON FT_TBL.CommodityID = KEY_TBL.[KEY] 
                                                --AND NOT EXISTS ( SELECT
--                                                                                                1
--                                                                                                FROM
--                                                                                                #CommoditySearchResult
--                                                                                                WHERE
--                                                                                                MasterSupplierIdentificationID = FT_TBL.MasterSupplierIdentificationID )
                    WHERE
                        ( ( ( @InputSegmentID != '' OR @InputSegmentID IS NOT NULL ) AND ( FT_TBL.[CommoditySegmentID] IN (SELECT IDs FROM @SegmentIDs ) ) ) OR ( @InputSegmentID = '' OR @InputSegmentID IS  NULL ) ) 
                    GROUP BY
                        FT_TBL.CommodityID
					OPTION(RECOMPILE)
        --select * from #CommoditySearchResult

    END

-------------------------get the groups that hit on commodity - search only on comm ids

IF ( LTRIM(RTRIM(@InputCommoditySearchPhrase)) = '' OR @InputCommoditySearchPhrase IS NULL ) 
                and ( @InputCommodityID != '' AND @InputCommodityID IS NOT NULL )
    BEGIN
PRINT 'comm ids'
        INSERT INTO #CommoditySearchResult
                SELECT --DISTINCT comm ids
                        --NULL MasterSupplierIdentificationID   
                        --                        ,NULL SupplierNumber 
                        --                        ,NULL LegalName
                        --                        ,NULL TradingName 
                        --                        ,NULL SupplierCommGroupID 
                                                FT_TBL.CommodityID
                               
                    FROM
                        [vFTSMDCommodityXML] AS FT_TBL
                       
                    WHERE
                                                        ( ( ( @InputCommodityID != '' OR @InputCommodityID IS NOT NULL ) AND ( FT_TBL.[CommodityID] IN (SELECT   IDs FROM  @CommodityIDs ) ) ))
                    GROUP BY
                        FT_TBL.CommodityID
					OPTION(RECOMPILE)
                --select * from #CommoditySearchResult
                --order by LegalName
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13282' -- l1 and l4 -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','13282' -- no hit because women boot is not 13282
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', '','','','','','','13283' -- l4 comm
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13282,16852' -- l1 and l4 and l3 -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13282,16852,15541' -- l1 and l4 and l3 and l2 -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','15541' -- l2 -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','' -- nothing -- comm filter
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'home', '','','','','','','15541' -- l2 -- comm filter

    END

-------------------------get the groups that hit on commodity - search only on class ids

        IF  ( LTRIM(RTRIM(@InputCommoditySearchPhrase)) = '' OR @InputCommoditySearchPhrase IS NULL ) 
                and ( @InputClassID != '' AND @InputClassID IS NOT NULL )
                            BEGIN
                    PRINT 'class ids'
                                    INSERT INTO #CommoditySearchResult
                                                SELECT --DISTINCT comm ids
                                                --                NULL MasterSupplierIdentificationID   
                                                --,NULL SupplierNumber 
                                                --,NULL LegalName
                                                --,NULL TradingName 
                                                --,NULL SupplierCommGroupID 
                                                FT_TBL.CommodityID
                               
                                                        FROM
                                                                [vFTSMDCommodityXML] AS FT_TBL
                       
                                                        WHERE
                                                                    ( ( ( @InputClassID != '' OR @InputClassID IS NOT NULL ) AND ( FT_TBL.[CommodityClassID] IN (  SELECT IDs FROM @ClassIDs ) ) )  ) 
                                                        GROUP BY
                                                                FT_TBL.CommodityID
														OPTION(RECOMPILE)

                            END

-------------------------get the groups that hit on commodity - search only on fam ids

        IF  ( LTRIM(RTRIM(@InputCommoditySearchPhrase)) = '' OR @InputCommoditySearchPhrase IS NULL )  
                            and ( @InputFamilyID != '' AND @InputFamilyID IS NOT NULL ) 
                            BEGIN
                    PRINT 'family ids'
                                    INSERT INTO #CommoditySearchResult
                                                SELECT --DISTINCT comm ids
                                                --                NULL MasterSupplierIdentificationID   
                                                --,NULL SupplierNumber 
                                                --,NULL LegalName
                                                --,NULL TradingName 
                                                --,NULL SupplierCommGroupID 
                                                FT_TBL.CommodityID
                               
                                                        FROM
                                                                [vFTSMDCommodityXML] AS FT_TBL
                       
                                                        WHERE
                           
                                                                    ( ( ( @InputFamilyID != '' OR @InputFamilyID IS NOT NULL ) AND ( FT_TBL.[CommodityFamilyID] IN ( SELECT IDs FROM @FamilyIDs ) ) ) ) 
                                                                           
                                                        GROUP BY
                                                                FT_TBL.CommodityID
														OPTION(RECOMPILE)

                            END

-------------------------get the groups that hit on commodity - search only on segm ids

        IF  ( LTRIM(RTRIM(@InputCommoditySearchPhrase)) = '' OR @InputCommoditySearchPhrase IS NULL ) 
                    AND  ( @InputSegmentID != '' AND @InputSegmentID IS NOT NULL ) 
                            BEGIN
                    PRINT 'segment ids'
                                    INSERT INTO #CommoditySearchResult
                                                SELECT --DISTINCT comm ids
                                                --                NULL MasterSupplierIdentificationID   
                                                --,NULL SupplierNumber 
                                                --,NULL LegalName
                                                --,NULL TradingName 
                                                --,NULL SupplierCommGroupID 
                                                FT_TBL.CommodityID
                               
                                                        FROM
                                                                [vFTSMDCommodityXML] AS FT_TBL
                       
                                                        WHERE
                                            ( ( ( @InputSegmentID != '' OR @InputSegmentID IS NOT NULL ) AND ( FT_TBL.[CommoditySegmentID] IN (SELECT IDs FROM @SegmentIDs ) ) ) ) 
                                                        GROUP BY
                                                                FT_TBL.CommodityID
														OPTION(RECOMPILE)
                                                                --select count(*) from #CommoditySearchResult

                            END

----------------------------unpack loc id's into tables

        --Split the District IDs
IF @InputDistrictID != '' OR @InputDistrictID IS NOT NULL
    BEGIN
        --PRINT 'y'
        DECLARE @DistrictIDs TableType
        INSERT INTO @DistrictIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputDistrictID, ',')
    END

        --Split the Province IDs
IF @InputProvinceID != '' OR @InputProvinceID IS NOT NULL
    BEGIN
        --PRINT 'x'
        DECLARE @ProvinceIDs TableType
        INSERT INTO @ProvinceIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputProvinceID, ',')
    END

        --Split the Municipality IDs
IF @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL
    BEGIN
        --PRINT 'y'
        DECLARE @MunicipalityIDs TableType
        INSERT INTO @MunicipalityIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputMunicipalityID, ',')
    END

        --Split the City IDs
IF @InputCityID != '' OR @InputCityID IS NOT NULL
    BEGIN
        --PRINT 'y'
        DECLARE @CityIDs TableType
        INSERT INTO @CityIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputCityID, ',')
    END

        --Split the Suburb IDs
IF @InputSuburbID != '' OR @InputSuburbID IS NOT NULL
    BEGIN
        --PRINT 'y'
        DECLARE @SuburbIDs TableType
        INSERT INTO @SuburbIDs
                ( IDs )
                SELECT
                        val
                    FROM
                        dbo.FTSCSDSplit(@InputSuburbID, ',')
    END

        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','' -- nothing
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabi','','','','','','','','' -- l4 on loc, l2 on nw
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabi','','','','','','','','','','','','18839' -- l4 on loc, l2 on nw
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','18839' -- l4 on loc, l2 on nw

---------------------------------------------------------------search result on location (ward selected)
IF OBJECT_ID('tempdb..#LocalitySearchResult') IS NOT NULL
    DROP TABLE #LocalitySearchResult;

CREATE TABLE #LocalitySearchResult
    (
        MasterSupplierIdentificationID INT NULL
    ,SupplierNumber VARCHAR(11) NULL
    ,LegalName VARCHAR(200) NULL
    ,TradingName VARCHAR(200) NULL
                ,SupplierCommGroupID INT NULL
                --,WardID INT NULL
    )

                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabi','','','','','','','','' -- l4 on loc, l2 on nw
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabi','','','','','','','','','','','','18839' -- l4 on loc, l2 on nw
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabi','','','','','','','','','','','11653','' -- l4 on loc, l2 on nw
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabi','','','','','','','','','','209','','' -- l4 on loc, l2 on nw
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabi','','','','','','','','','5','','','' -- l4 on loc, l2 on nw
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'sabi','','','','','','','','46','','','','' -- l4 on loc, l2 on nw
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'central','','','','','','','','','','','','' -- l4 on loc, l1 on loc
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'central','','','','','','','','','','','','18143' -- l1 on loc - because central word hits on 2 but suburbid filters

--------------------------------search result on location - phrase only

                IF LTRIM(RTRIM(@InputLocationSearchPhrase)) != '' AND @InputLocationSearchPhrase IS NOT NULL 
                    AND ( @InputDistrictID = '' or @InputDistrictID IS NULL ) 
                    AND ( @InputProvinceID = '' or @InputProvinceID IS  NULL ) 
                    AND ( @InputMunicipalityID = '' or @InputMunicipalityID IS  NULL ) 
                    AND ( @InputCityID = '' or @InputCityID IS  NULL ) 
                    AND ( @InputSuburbID = '' or @InputSuburbID IS  NULL )
    BEGIN
                print 'loc phrase'
        INSERT INTO #LocalitySearchResult --#LocationSearchResult
                SELECT --DISTINCT loc phrase
                        null MasterSupplierIdentificationID
                                            ,null SupplierNumber
                                            ,null LegalName
                                            ,null TradingName
                                            ,mcl.MasterCommodityID SupplierCommGroupID
                              
                    FROM
                        CONTAINSTABLE(vFTSMDLocalityXML, [FullLocalityName], @LocalLocationSearchPhrase) AS KEY_TBL
                        INNER JOIN vFTSMDLocalityXML AS FT_TBL ON FT_TBL.WardID= KEY_TBL.[KEY]
                                                inner join MasterCommodityLocation mcl on mcl.WardID=FT_TBL.wardid
                    GROUP BY
                        mcl.MasterCommodityID
					OPTION(RECOMPILE)
                --select * from #LocalitySearchResult
    END

--------------------------------search result on location - phrase and ids

                IF LTRIM(RTRIM(@InputLocationSearchPhrase)) != '' AND @InputLocationSearchPhrase IS NOT NULL 
                    AND ( ( @InputDistrictID != '' and @InputDistrictID IS not NULL ) 
                    or ( @InputProvinceID != '' and @InputProvinceID IS  NOT NULL ) 
                    or ( @InputMunicipalityID != '' and @InputMunicipalityID IS not NULL ) 
                    or ( @InputCityID != '' and @InputCityID IS not NULL ) 
                    or ( @InputSuburbID != '' and @InputSuburbID IS not NULL ) ) 
    BEGIN
                print 'loc phrase ids'
        INSERT INTO #LocalitySearchResult--#LocationSearchResult
                SELECT --DISTINCT loc phrase and ids
                        null MasterSupplierIdentificationID
                                            ,null SupplierNumber
                                            ,null LegalName
                                            ,null TradingName
                                            ,mcl.MasterCommodityID SupplierCommGroupID
                    FROM
                        CONTAINSTABLE(vFTSMDLocalityXML, [FullLocalityName], @LocalLocationSearchPhrase) AS KEY_TBL
                        INNER JOIN vFTSMDLocalityXML AS FT_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
                                                inner join MasterCommodityLocation mcl on mcl.WardID=FT_TBL.wardid
                    WHERE
                                                ( ( ( @InputDistrictID != '' OR @InputDistrictID IS NOT NULL ) AND ( FT_TBL.[DistrictID] IN ( SELECT IDs FROM @DistrictIDs ) ) ) OR ( @InputDistrictID = '' OR @InputDistrictID IS  NULL ) ) 
                                                AND ( ( ( @InputProvinceID != '' OR @InputProvinceID IS NOT NULL ) AND ( FT_TBL.[ProvinceID] IN ( SELECT IDs FROM @ProvinceIDs ) ) ) OR ( @InputProvinceID = '' OR @InputProvinceID IS  NULL ) ) 
                                                AND ( ( ( @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL ) AND ( FT_TBL.[MunicipalityID] IN ( SELECT IDs FROM  @MunicipalityIDs ) ) ) OR ( @InputMunicipalityID = '' OR @InputMunicipalityID IS  NULL ) ) 
                                                AND ( ( ( @InputCityID != '' OR @InputCityID IS NOT NULL ) AND ( FT_TBL.[CityID] IN ( SELECT IDs FROM @CityIDs ) ) ) OR ( @InputCityID = '' OR @InputCityID IS  NULL ) ) 
                                                AND ( ( ( @InputSuburbID != '' OR @InputSuburbID IS NOT NULL ) AND ( FT_TBL.[SuburbID] IN ( SELECT IDs FROM @SuburbIDs ) ) ) OR ( @InputSuburbID = '' OR @InputSuburbID IS  NULL ) ) 

                    GROUP BY
                        mcl.MasterCommodityID
					OPTION(RECOMPILE)
                --select * from #LocalitySearchResult
    END

                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','' -- l4 on loc, l2 on nw
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','18839' -- l4 on loc (before nw handled IDs)
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','18839,18143' -- l4 and l1 on loc (before nw handled IDs)
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','11653','' -- l4 on loc (before nw handled IDs)
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','209','','' -- l4 on loc (before nw handled IDs)
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','5','','','' -- l4 on loc (before nw handled IDs)
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','46','','','','' -- l4 on loc (before nw handled IDs)

--------------------------------search result on location - suburb ids only

IF ( ( LTRIM(RTRIM(@InputLocationSearchPhrase)) = '' OR @InputLocationSearchPhrase IS NULL ) 
                --AND ( ( @InputDistrictID != '' AND @InputDistrictID IS NOT NULL ) 
                --     OR ( @InputProvinceID != '' AND @InputProvinceID IS NOT NULL ) 
                --     OR ( @InputMunicipalityID != '' AND @InputMunicipalityID IS NOT NULL ) 
                --     OR ( @InputCityID != '' AND @InputCityID IS NOT NULL ) 
                --     OR 
                and ( @InputSuburbID != '' AND @InputSuburbID IS NOT NULL ) ) 
    BEGIN
                print 'sub loc ids'
                ---- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','','','','','','','','','','','','','21293'
        INSERT INTO #LocalitySearchResult--#LocationSearchResult
                SELECT --DISTINCT sub loc ids
                        null MasterSupplierIdentificationID
                                            ,null SupplierNumber
                                            ,null LegalName
                                            ,null TradingName
                                            ,mcl.MasterCommodityID SupplierCommGroupID
                               
                    FROM
                        vFTSMDLocalityXML AS FT_TBL
                                                inner join MasterCommodityLocation mcl on mcl.WardID=FT_TBL.wardid

                    WHERE
                                                --( ( ( @InputDistrictID != '' OR @InputDistrictID IS NOT NULL ) AND ( FT_TBL.[DistrictID] IN ( SELECT IDs FROM @DistrictIDs ) ) ) ) 
                                                --or ( ( ( @InputProvinceID != '' OR @InputProvinceID IS NOT NULL ) AND ( FT_TBL.[ProvinceID] IN ( SELECT IDs FROM @ProvinceIDs ) ) )) 
                                                --or ( ( ( @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL ) AND ( FT_TBL.[MunicipalityID] IN ( SELECT IDs FROM  @MunicipalityIDs ) ) )  ) 
                                                --or ( ( ( @InputCityID != '' OR @InputCityID IS NOT NULL ) AND ( FT_TBL.[CityID] IN ( SELECT IDs FROM @CityIDs ) ) ) ) 
                                                --or 
                                                ( ( ( @InputSuburbID != '' OR @InputSuburbID IS NOT NULL ) AND ( FT_TBL.[SuburbID] IN ( SELECT IDs FROM @SuburbIDs ) ) ) ) 

                    GROUP BY
                        mcl.MasterCommodityID
					OPTION(RECOMPILE)
                --select * from #LocalitySearchResult                                                           
    END

--------------------------------search result on location - city ids only

IF  ( LTRIM(RTRIM(@InputLocationSearchPhrase)) = '' OR @InputLocationSearchPhrase IS NULL ) 
                    and ( @InputCityID != '' AND @InputCityID IS NOT NULL ) 
    BEGIN
                print 'city loc ids'
                ---- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','','','','','','','','','','','','','21293'
        INSERT INTO #LocalitySearchResult--#LocationSearchResult
                SELECT --DISTINCT city loc ids
                        null MasterSupplierIdentificationID
                                            ,null SupplierNumber
                                            ,null LegalName
                                            ,null TradingName
                                            ,mcl.MasterCommodityID SupplierCommGroupID
                               
                    FROM
                        vFTSMDLocalityXML AS FT_TBL
                                                inner join MasterCommodityLocation mcl on mcl.WardID=FT_TBL.wardid

                    WHERE
                                                ( ( ( @InputCityID != '' OR @InputCityID IS NOT NULL ) AND ( FT_TBL.[CityID] IN ( SELECT IDs FROM @CityIDs ) ) ) ) 
                    GROUP BY
                        mcl.MasterCommodityID
					OPTION(RECOMPILE)
                --select * from #LocalitySearchResult
    END

--------------------------------search result on location - mun ids only

IF  ( LTRIM(RTRIM(@InputLocationSearchPhrase)) = '' OR @InputLocationSearchPhrase IS NULL ) 
                    and ( @InputMunicipalityID != '' AND @InputMunicipalityID IS NOT NULL ) 
    BEGIN
                print 'loc mun ids: ln 963'
                ---- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','','','','','','','','','','','','','21293'
        INSERT INTO #LocalitySearchResult--#LocationSearchResult
                SELECT --DISTINCT mun loc ids
                        null MasterSupplierIdentificationID
                                            ,null SupplierNumber
                                            ,null LegalName
                                            ,null TradingName
                                            ,mcl.MasterCommodityID SupplierCommGroupID
                               
                    FROM
                        vFTSMDLocalityXML AS FT_TBL
                                                inner join MasterCommodityLocation mcl on mcl.WardID=FT_TBL.wardid
                    WHERE
                                                        ( ( ( @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL ) AND ( FT_TBL.[MunicipalityID] IN ( SELECT IDs FROM  @MunicipalityIDs ) ) )  ) 

                    GROUP BY
                        mcl.MasterCommodityID
					OPTION(RECOMPILE)
                --select * from #LocalitySearchResult
    END

--------------------------------search result on location - distr ids only

IF  ( LTRIM(RTRIM(@InputLocationSearchPhrase)) = '' OR @InputLocationSearchPhrase IS NULL ) 
                AND ( @InputDistrictID != '' AND @InputDistrictID IS NOT NULL ) 

    BEGIN
                print 'loc distr ids: ln 992'
                ---- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','','','','','','','','','','','','','21293'
        INSERT INTO #LocalitySearchResult--#LocationSearchResult
                SELECT --DISTINCT distr loc ids
                        null MasterSupplierIdentificationID
                                            ,null SupplierNumber
                                            ,null LegalName
                                            ,null TradingName
                                            ,mcl.MasterCommodityID SupplierCommGroupID
                               
                    FROM
                        vFTSMDLocalityXML AS FT_TBL
                                                inner join MasterCommodityLocation mcl on mcl.WardID=FT_TBL.wardid

                    WHERE
                                                ( ( ( @InputDistrictID != '' OR @InputDistrictID IS NOT NULL ) AND ( FT_TBL.[DistrictID] IN ( SELECT IDs FROM @DistrictIDs ) ) ) ) 

                    GROUP BY
                        mcl.MasterCommodityID
					OPTION(RECOMPILE)
                --select * from #LocalitySearchResult
    END

--------------------------------search result on location - ids only

IF ( LTRIM(RTRIM(@InputLocationSearchPhrase)) = '' OR @InputLocationSearchPhrase IS NULL ) 
                    and ( @InputProvinceID != '' AND @InputProvinceID IS NOT NULL ) 
    BEGIN
                print 'loc prov ids: ln 1020'
                ---- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','','','','','','','','','','','','','21293'
        INSERT INTO #LocalitySearchResult--#LocationSearchResult
                SELECT --DISTINCT prov loc ids
                        null MasterSupplierIdentificationID
                                            ,null SupplierNumber
                                            ,null LegalName
                                            ,null TradingName
                                            ,mcl.MasterCommodityID SupplierCommGroupID
                               
                    FROM
                        vFTSMDLocalityXML AS FT_TBL
                                                inner join MasterCommodityLocation mcl on mcl.WardID=FT_TBL.wardid

                    WHERE
                                                ( ( ( @InputProvinceID != '' OR @InputProvinceID IS NOT NULL ) AND ( FT_TBL.[ProvinceID] IN ( SELECT IDs FROM @ProvinceIDs ) ) )) 

                    GROUP BY
                        mcl.MasterCommodityID
					OPTION(RECOMPILE)
                --select * from #LocalitySearchResult
    END

---------------------------------------------------------------search result on nw
-- There is no FTS view that shows all suppliers that has NW and then all the location levels down to suburb becuase there is no unique key for such a result
-- Therefore, search the location MasterData and if it hits, then add all the masters that are nationwide. This way if garbage like xyz is typed in, 
-- MD would be empty and thus no nw suppliers inserted
-- If a commodity is passed in (word or IDs), then returning suppliers that are nw but does not provide that commodity does not make sense,
-- so the code below only gets nw suppliers if the commodity is blank and the user only search on locality

--DECLARE @LocalLocationSearchPhrase AS VARCHAR(50)='"rust*"'
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','cape' -- hits on l2 nw and l3 pw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','GAU' -- hits on l2 nw and l1 loc
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','mang' -- hits on l2 nw and l1 addr
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','pofadd' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','pofadd','','','','','','','','','','','','9431' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','','','','9431' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','pofadd','','','','','','','','','','','6932','' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','pofadd','','','','','','','','','','80','','' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','pofadd','','','','','','','','','6','','','' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','pofadd','','','','','','','','22','','','','' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','pofadd','','','','','','','','2','','','','' -- nothing because pofadd and distr 2 is not in same place


-------------------------------------search result on nw - phrase only

if  LTRIM(RTRIM(@InputLocationSearchPhrase)) != ''
        AND ( @InputDistrictID = '' OR @InputDistrictID IS NULL ) 
        AND ( @InputProvinceID = '' OR @InputProvinceID IS NULL ) 
        AND ( @InputMunicipalityID = '' OR @InputMunicipalityID IS NULL ) 
        AND ( @InputCityID = '' OR @InputCityID IS NULL )
        AND ( @InputSuburbID = '' OR @InputSuburbID IS NULL )
BEGIN

        print 'nw phrase: ln 1074'
    INSERT INTO #LocalitySearchResult--#NationWideSearchResult
            SELECT --DISTINCT nw phrase
                    null MasterSupplierIdentificationID
                                        ,null SupplierNumber
                                        ,null LegalName
                                        ,null TradingName
                                        ,mc.MasterCommodityID SupplierCommGroupID
                                        from MasterCommodity mc
                WHERE
                    mc.Nationwide = 1 AND EXISTS ( SELECT
                                                            1
                                                        FROM
                                                            CONTAINSTABLE(vFTSMDLocalityXML, [FullLocalityName], @LocalLocationSearchPhrase) AS KEY_TBL
                                                            INNER JOIN vFTSMDLocalityXML AS FT_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
                                                                                                        )
                GROUP BY
                                    mc.MasterCommodityID 
				OPTION(RECOMPILE)
        --select * from #LocalitySearchResult
END

-------------------------------------search result on nw - phrase and ids

if LTRIM(RTRIM(@InputLocationSearchPhrase)) != ''
        AND (( @InputDistrictID != '' and @InputDistrictID IS NOT NULL ) 
        or ( @InputProvinceID != '' and @InputProvinceID IS NOT NULL ) 
        or ( @InputMunicipalityID != '' and @InputMunicipalityID IS NOT NULL ) 
        or ( @InputCityID != '' and @InputCityID IS NOT NULL )
        or ( @InputSuburbID != '' and @InputSuburbID IS NOT NULL ))
BEGIN
        print 'nw phrase ids: ln 1104'

    INSERT INTO #LocalitySearchResult--#NationWideSearchResult
            SELECT --DISTINCT nw phrase ids
                    null MasterSupplierIdentificationID
                                        ,null SupplierNumber
                                        ,null LegalName
                                        ,null TradingName
                                        ,mc.MasterCommodityID SupplierCommGroupID
                                        from MasterCommodity mc
                WHERE
                    mc.Nationwide = 1 AND EXISTS ( SELECT
                                                            1
                                                        FROM
                                                            CONTAINSTABLE(vFTSMDLocalityXML, [FullLocalityName], @LocalLocationSearchPhrase) AS KEY_TBL
                                                            INNER JOIN vFTSMDLocalityXML AS FT_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
                                                        WHERE
                                                            ( ( ( @InputDistrictID != '' OR @InputDistrictID IS NOT NULL ) AND ( FT_TBL.[DistrictID] IN ( SELECT IDs FROM @DistrictIDs ) ) ) OR ( @InputDistrictID = '' OR @InputDistrictID IS  NULL ) ) 
                                                                                                                AND ( ( ( @InputProvinceID != '' OR @InputProvinceID IS NOT NULL ) AND ( FT_TBL.[ProvinceID] IN ( SELECT IDs FROM @ProvinceIDs ) ) ) OR ( @InputProvinceID = '' OR @InputProvinceID IS  NULL ) ) 
                                                                                                                AND ( ( ( @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL ) AND ( FT_TBL.[MunicipalityID] IN ( SELECT IDs FROM  @MunicipalityIDs ) ) ) OR ( @InputMunicipalityID = '' OR @InputMunicipalityID IS  NULL ) ) 
                                                                                                                AND ( ( ( @InputCityID != '' OR @InputCityID IS NOT NULL ) AND ( FT_TBL.[CityID] IN ( SELECT IDs FROM @CityIDs ) ) ) OR ( @InputCityID = '' OR @InputCityID IS  NULL ) ) 
                                                                                                                AND ( ( ( @InputSuburbID != '' OR @InputSuburbID IS NOT NULL ) AND ( FT_TBL.[SuburbID] IN ( SELECT IDs FROM @SuburbIDs ) ) ) OR ( @InputSuburbID = '' OR @InputSuburbID IS  NULL ) ) 
                                                                                                        )
                GROUP BY
                                        mc.MasterCommodityID 
				OPTION(RECOMPILE)
        --select * from #LocalitySearchResult
END

        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '','pofadd' -- hits on l2 nw
        -- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','','','','' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','','','','9431' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','','','6932','' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','','80','','' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','6','','','' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','22','','','','' -- hits on l2 nw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','2','','','','' -- nothing because pofadd and distr 2 is not in same place

-------------------------------------search result on nw -  ids

if (LTRIM(RTRIM(@InputLocationSearchPhrase)) = ''
        AND (( @InputDistrictID != '' and @InputDistrictID IS NOT NULL ) 
        or ( @InputProvinceID != '' and @InputProvinceID IS NOT NULL ) 
        or ( @InputMunicipalityID != '' and @InputMunicipalityID IS NOT NULL ) 
        or ( @InputCityID != '' and @InputCityID IS NOT NULL )
        or ( @InputSuburbID != '' and @InputSuburbID IS NOT NULL )))
BEGIN
        print 'nw ids: ln 1150'
            INSERT INTO #LocalitySearchResult--#NationWideSearchResult
                    SELECT --DISTINCT nw ids
                    null MasterSupplierIdentificationID
                                        ,null SupplierNumber
                                        ,null LegalName
                                        ,null TradingName
                                        ,mc.MasterCommodityID SupplierCommGroupID
                                        from MasterCommodity mc
                        WHERE
                            mc.Nationwide = 1 AND EXISTS ( SELECT
                                                                    1
                                                                FROM
                                                                    vFTSMDLocalityXML AS FT_TBL1
                                                                WHERE
                                                                        ( ( ( @InputDistrictID != '' OR @InputDistrictID IS NOT NULL ) AND ( FT_TBL1.[DistrictID] IN ( SELECT IDs FROM @DistrictIDs ) ) ) ) 
                                                                                                                or ( ( ( @InputProvinceID != '' OR @InputProvinceID IS NOT NULL ) AND ( FT_TBL1.[ProvinceID] IN ( SELECT IDs FROM @ProvinceIDs ) ) ) ) 
                                                                                                                or ( ( ( @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL ) AND ( FT_TBL1.[MunicipalityID] IN ( SELECT IDs FROM  @MunicipalityIDs ) ) ) ) 
                                                                                                                or ( ( ( @InputCityID != '' OR @InputCityID IS NOT NULL ) AND ( FT_TBL1.[CityID] IN ( SELECT IDs FROM @CityIDs ) ) ) ) 
                                                                                                                or ( ( ( @InputSuburbID != '' OR @InputSuburbID IS NOT NULL ) AND ( FT_TBL1.[SuburbID] IN ( SELECT IDs FROM @SuburbIDs ) ) ) ) 
                                                                                                                )
                                                GROUP BY
                                                        mc.MasterCommodityID 
												OPTION(RECOMPILE)
        --select * from #LocalitySearchResult
        END

---------------------------------------------------------------search result on pw

--------------------------------------search result on pw - phrase only

if LTRIM(RTRIM(@InputLocationSearchPhrase)) != ''
        AND ( @InputDistrictID = '' OR @InputDistrictID IS NULL ) 
        AND ( @InputProvinceID = '' OR @InputProvinceID IS NULL ) 
        AND ( @InputMunicipalityID = '' OR @InputMunicipalityID IS NULL ) 
        AND ( @InputCityID = '' OR @InputCityID IS NULL )
        AND ( @InputSuburbID = '' OR @InputSuburbID IS NULL )

BEGIN

        PRINT 'pw phrase: ln 1190'
    INSERT INTO #LocalitySearchResult--#ProvinceWideSearchResult
            SELECT --DISTINCT pw phrase
                    null MasterSupplierIdentificationID
                                        ,null SupplierNumber
                                        ,null LegalName
                                        ,null TradingName
                                        ,mcp.MasterCommodityID SupplierCommGroupID
                                        from  MasterCommodity mc 
                                                INNER JOIN [dbo].[MasterCommodityProvince] mcp ON mcp.[MasterCommodityID] = mc.MasterCommodityID--FT_TBL.SupplierCommGroupID
                                                INNER JOIN (
                                    SELECT --DISTINCT
                                        provinceid
                                    FROM
                                        CONTAINSTABLE(vFTSMDLocalityXML, [FullLocalityName], @LocalLocationSearchPhrase) AS KEY_TBL
                                        INNER JOIN vFTSMDLocalityXML AS FT_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
                                    GROUP BY
                                        [ProvinceID]
                                ) a ON a.provinceid = mcp.[ProvinceID]
                WHERE
                    mc.ProvinceWide=1
                                        --FT_TBL.ProvinceWide = 1
                GROUP BY
                                        mcp.MasterCommodityID
				OPTION(RECOMPILE)

        --select * from #LocalitySearchResult
END

--------------------------------------search result on pw - phrase and ids
              
IF LTRIM(RTRIM(@InputLocationSearchPhrase)) != ''
        AND (( @InputDistrictID != '' and @InputDistrictID IS NOT NULL ) 
        or ( @InputProvinceID != '' and @InputProvinceID IS NOT NULL ) 
        or ( @InputMunicipalityID != '' and @InputMunicipalityID IS NOT NULL ) 
        or ( @InputCityID != '' and @InputCityID IS NOT NULL )
        or ( @InputSuburbID != '' and @InputSuburbID IS NOT NULL ))
BEGIN

        print 'pw phrase ids: ln 1229'
    INSERT INTO #LocalitySearchResult--#ProvinceWideSearchResult
            SELECT --DISTINCT pw phrase ids
                    null MasterSupplierIdentificationID
                                        ,null SupplierNumber
                                        ,null LegalName
                                        ,null TradingName
                                        ,mcp.MasterCommodityID SupplierCommGroupID
                                        from  MasterCommodity mc 
                                                INNER JOIN [dbo].[MasterCommodityProvince] mcp ON mcp.[MasterCommodityID] = mc.MasterCommodityID--FT_TBL.SupplierCommGroupID
                                                INNER JOIN (
                                    SELECT --DISTINCT
                                        provinceid
                                    FROM
                                        CONTAINSTABLE(vFTSMDLocalityXML, [FullLocalityName], @LocalLocationSearchPhrase) AS KEY_TBL
                                        INNER JOIN vFTSMDLocalityXML AS FT_TBL ON FT_TBL.WardID = KEY_TBL.[KEY]
                                    WHERE
                                        ( ( ( @InputDistrictID != '' OR @InputDistrictID IS NOT NULL ) AND ( FT_TBL.[DistrictID] IN ( SELECT IDs FROM @DistrictIDs ) ) ) OR ( @InputDistrictID = '' OR @InputDistrictID IS  NULL ) ) 
                                                                                                                AND ( ( ( @InputProvinceID != '' OR @InputProvinceID IS NOT NULL ) AND ( FT_TBL.[ProvinceID] IN ( SELECT IDs FROM @ProvinceIDs ) ) ) OR ( @InputProvinceID = '' OR @InputProvinceID IS  NULL ) ) 
                                                                                                                AND ( ( ( @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL ) AND ( FT_TBL.[MunicipalityID] IN ( SELECT IDs FROM  @MunicipalityIDs ) ) ) OR ( @InputMunicipalityID = '' OR @InputMunicipalityID IS  NULL ) ) 
                                                                                                                AND ( ( ( @InputCityID != '' OR @InputCityID IS NOT NULL ) AND ( FT_TBL.[CityID] IN ( SELECT IDs FROM @CityIDs ) ) ) OR ( @InputCityID = '' OR @InputCityID IS  NULL ) ) 
                                                                                                                AND ( ( ( @InputSuburbID != '' OR @InputSuburbID IS NOT NULL ) AND ( FT_TBL.[SuburbID] IN ( SELECT IDs FROM @SuburbIDs ) ) ) OR ( @InputSuburbID = '' OR @InputSuburbID IS  NULL ) ) 
                                    GROUP BY
                                        [ProvinceID]
                                ) a ON a.provinceid = mcp.[ProvinceID]
                WHERE
                    mc.ProvinceWide = 1
                GROUP BY
                                        mcp.MasterCommodityID
				OPTION(RECOMPILE)
        --select * from #LocalitySearchResult
END

-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','' -- nothing
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','stellen' -- hits on l2 nw and l3 pw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','','','','220' -- hits on l2 nw and l3 pw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','','','112','' -- hits on l2 nw and l3 pw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','','8','','' -- hits on l2 nw and l3 pw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','','9','','','' -- hits on l2 nw and l3 pw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','','','','','','','','','2','','','','' -- hits on l2 nw and l3 pw
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '','pofadd','','','','','','','','2','','','','' -- nothing - pofadd and distr 2 not in same place

--------------------------------------search result on pw - ids

IF LTRIM(RTRIM(@InputLocationSearchPhrase)) = ''
        AND (( @InputDistrictID != '' and @InputDistrictID IS NOT NULL ) 
        or ( @InputProvinceID != '' and @InputProvinceID IS NOT NULL ) 
        or ( @InputMunicipalityID != '' and @InputMunicipalityID IS NOT NULL ) 
        or ( @InputCityID != '' and @InputCityID IS NOT NULL )
        or ( @InputSuburbID != '' and @InputSuburbID IS NOT NULL ))
BEGIN
        print 'pw ids'
    IF ( ( LTRIM(RTRIM(@InputLocationSearchPhrase)) = '' OR @InputLocationSearchPhrase IS NULL ) AND ( ( @InputDistrictID != '' AND @InputDistrictID IS NOT NULL ) OR ( @InputProvinceID != '' AND @InputProvinceID IS NOT NULL ) OR ( @InputMunicipalityID != '' AND @InputMunicipalityID IS NOT NULL ) OR ( @InputCityID != '' AND @InputCityID IS NOT NULL ) OR ( @InputSuburbID != '' AND @InputSuburbID IS NOT NULL ) ) )
        BEGIN

            INSERT INTO #LocalitySearchResult--#ProvinceWideSearchResult
                    SELECT --DISTINCT  pw ids
                    null MasterSupplierIdentificationID
                                        ,null SupplierNumber
                                        ,null LegalName
                                        ,null TradingName
                                        ,mcp.MasterCommodityID SupplierCommGroupID
                                        from  MasterCommodity mc 
                                                INNER JOIN [dbo].[MasterCommodityProvince] mcp ON mcp.[MasterCommodityID] = mc.MasterCommodityID--FT_TBL.SupplierCommGroupID
                                                INNER JOIN (
                                            SELECT --DISTINCT
                                                provinceid
                                            FROM
                                                vFTSMDLocalityXML AS FT_TBL

                                            WHERE
                                                    ( ( ( @InputDistrictID != '' OR @InputDistrictID IS NOT NULL ) AND ( FT_TBL.[DistrictID] IN ( SELECT IDs FROM @DistrictIDs ) ) ) ) 
                                                                                                                or ( ( ( @InputProvinceID != '' OR @InputProvinceID IS NOT NULL ) AND ( FT_TBL.[ProvinceID] IN ( SELECT IDs FROM @ProvinceIDs ) ) )) 
                                                                                                                or ( ( ( @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL ) AND ( FT_TBL.[MunicipalityID] IN ( SELECT IDs FROM  @MunicipalityIDs ) ) )  ) 
                                                                                                                or ( ( ( @InputCityID != '' OR @InputCityID IS NOT NULL ) AND ( FT_TBL.[CityID] IN ( SELECT IDs FROM @CityIDs ) ) ) ) 
                                                                                                                or ( ( ( @InputSuburbID != '' OR @InputSuburbID IS NOT NULL ) AND ( FT_TBL.[SuburbID] IN ( SELECT IDs FROM @SuburbIDs ) ) ) ) 
                                            GROUP BY
                                                provinceid
                                        ) a ON a.provinceid = mcp.[ProvinceID]
                        WHERE
                            mc.ProvinceWide = 1
                        GROUP BY
                                                        mcp.MasterCommodityID
						OPTION(RECOMPILE)
        END
        --select * from #LocalitySearchResult
END

------------------------------------------------------------------------create total results set table
--select count(*) from #CommoditySearchResult

--DECLARE @TotalSearch varchar(20)=''

--IF OBJECT_ID('tempdb..#TotalSearchResult') IS NOT NULL
--    DROP TABLE #TotalSearchResult;

--CREATE TABLE #TotalSearchResult
--    (
--        MasterSupplierIdentificationID INT NULL
--    ,MasterCommodityID INT NULL
--    ,SupplierNumber VARCHAR(11) NULL
--    ,LegalName VARCHAR(500) NULL
--    ,TradingName VARCHAR(500) NULL
--    ,[Name] VARCHAR(500) NULL
--    ,[Surname] VARCHAR(500) NULL
--    ,[EmailAddress] VARCHAR(500) NULL
--    ,[CellphoneNumber] VARCHAR(500) NULL
--    ,LocalAddress BIT NULL
--    ,LocationSpecific BIT NULL
--    ,ProvinceWide BIT NULL
--    ,NationWide BIT NULL
--    ,TaxStatus BIT NULL
--    ,RegistrationCode VARCHAR(50) NULL
--                ,Restricted BIT NULL
--                ,Active BIT NULL
--                ,InBusiness Int NULL
--    )

------------------------------------------------------------------------------Insert the commodity result set with comm groups

                -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','' -- hits on boot l1 and l4
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','pater' -- no hit because boot not delivered to pater
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','centurion' -- no hit because boot not delivered to pater
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','durban' -- no hit because boot not delivered to pater
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot', '','','','','','','13282' -- hits on boot l1 and l4
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13282' -- hits on boot l1 and l4
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','bela' -- hit on comm and loc L5 and localaddress
                -- EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel',''

        -- when only comm

       -- IF (LTRIM(RTRIM(@InputCommoditySearchPhrase)) != '' AND @InputCommoditySearchPhrase IS NOT NULL 
       --         OR ( @InputSegmentID != '' and @InputSegmentID IS NOT NULL ) 
       --             or ( @InputfamilyID != '' and @InputfamilyID IS NOT NULL ) 
       --             or ( @InputClassID != '' and @InputClassID IS NOT NULL ) 
       --             or ( @InputCommodityID != '' and @InputCommodityID IS NOT NULL ))
       --         AND 
       --         LTRIM(RTRIM(@InputLocationSearchPhrase)) = ''
       --         AND ( @InputDistrictID = '' OR @InputDistrictID IS NULL ) 
       --         AND ( @InputProvinceID = '' OR @InputProvinceID IS NULL ) 
       --         AND ( @InputMunicipalityID = '' OR @InputMunicipalityID IS NULL ) 
       --         AND ( @InputCityID = '' OR @InputCityID IS NULL )
       --         AND ( @InputSuburbID = '' OR @InputSuburbID IS NULL )
       --         begin

       --         IF (@InputHasValidBank = 0)
       --             BEGIN
       --                     print 'comm results only: ln 1372'
							--SELECT @TotalSearch = 'CommNoBank'
                            --INSERT INTO #TotalSearchResult --(MasterSupplierIdentificationID,MasterCommodityID,SupplierNumber,LegalName,TradingName)
                            ----SELECT DISTINCT --TOP (@LocalMaxResults)  -- comm result
                            ----            msi.MasterSupplierIdentificationID
                            ----        ,mc.MasterCommodityID
                            ----        ,msi.SupplierNumber
                            ----        ,msd.LegalName
                            ----        ,msd.TradingName
                            ----        ,NULL
                            ----        ,NULL
                            ----        ,NULL
                            ----        ,NULL
                            ----        ,0
                            ----        ,0
                            ----        ,0
                            ----        ,0
                            ----        ,NULL TaxStatus
                            ----        ,NULL RegistrationCode
                            ----        ,null Restricted
                            ----        ,null Active
                            ----        ,null InBusiness
                            ----        FROM
                            ----            #CommoditySearchResult csr
                            ----            INNER JOIN MasterCommodityGroupItem mcgi on csr.CommodityID=mcgi.CommodityID
                            ----            INNER JOIN MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupID
                            ----            INNER JOIN MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
                            ----            INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=mc.MasterCommodityID
                            ----            INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=lmsc.MasterSupplierIdentificationID
                            ----            INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
                            ----            INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
                            ----        WHERE
                            ----            mc.IsActive = 1                     
                    --END
                    --ELSE
                    --BEGIN 
                    --        print 'comm bank results only: ln 1407'
                            --INSERT INTO #TotalSearchResult --(MasterSupplierIdentificationID,MasterCommodityID,SupplierNumber,LegalName,TradingName)
                            --SELECT DISTINCT --TOP (@LocalMaxResults)  -- comm result
                            --            msi.MasterSupplierIdentificationID
                            --            ,mc.MasterCommodityID
                            --            ,msi.SupplierNumber
                            --            ,msd.LegalName
                            --            ,msd.TradingName
                            --            ,NULL
                            --            ,NULL
                            --            ,NULL
                            --            ,NULL
                            --            ,0
                            --            ,0
                            --            ,0
                            --            ,0
                            --            ,NULL TaxStatus
                            --            ,NULL RegistrationCode
                            --            ,null Restricted
                            --            ,null Active
                            --            ,null InBusiness
                            --        FROM
                            --            #CommoditySearchResult csr
                            --            INNER JOIN MasterCommodityGroupItem mcgi on csr.CommodityID=mcgi.CommodityID
                            --            INNER JOIN MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupID
                            --            INNER JOIN MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
                            --            INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=mc.MasterCommodityID
                            --            INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=lmsc.MasterSupplierIdentificationID
                            --            INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
                            --            INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
                            --            INNER JOIN LinkMasterBankAccount lmb WITH(NOLOCK) ON msi.MasterSupplierIdentificationID = lmb.MasterSupplierIdentificationID
                            --            INNER JOIN MasterBankAccount ba WITH(NOLOCK) ON lmb.MasterBankAccountID = ba.MasterBankAccountID
                            --            INNER JOIN MDBankVerificationStatus vs WITH(NOLOCK) ON ba.BankVerificationStatusID = vs.BankVerificationStatusID

                            --        WHERE
                            --            mc.IsActive = 1      AND
                            --            vs.EventCode = 'STATUS_VERIFIED' AND --'Verification Succeeded'
                            --            vs.IsActive = 1 
                --    END
                --END

------------------------------------------------------------------------------Insert or Update location

-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'la lucia','','','','','','','','','','','','' -- commid l4 locword l4 nw l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','14198' -- commid l4 locword l4 nw l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'la lucia','','','','','','','','','','','','14198' -- commid l4 locword l4 nw l2

        -- when only loc

        --IF (LTRIM(RTRIM(@InputLocationSearchPhrase)) != '' AND @InputLocationSearchPhrase IS NOT NULL 
        --        OR ( @InputDistrictID != '' and @InputDistrictID IS NOT NULL ) 
        --            or ( @InputProvinceID != '' and @InputProvinceID IS NOT NULL ) 
        --            or ( @InputMunicipalityID != '' and @InputMunicipalityID IS NOT NULL ) 
        --            or ( @InputCityID != '' and @InputCityID IS NOT NULL )
        --            or ( @InputSuburbID != '' and @InputSuburbID IS NOT NULL ))
        --        AND 
        --        LTRIM(RTRIM(@InputCommoditySearchPhrase)) = ''
        --        AND ( @InputSegmentID = '' OR @InputSegmentID IS NULL )
        --        AND ( @InputfamilyID = '' OR @InputfamilyID IS NULL ) 
        --        AND ( @InputClassID = '' OR @InputClassID IS NULL )
        --        AND ( @InputCommodityID = '' OR @InputCommodityID IS NULL )
        --        BEGIN

        --            IF (@InputHasValidBank = 0)
        --            BEGIN 
        --                            print 'loc results only: ln 1472'
                --                    INSERT INTO #TotalSearchResult  --(MasterSupplierIdentificationID,MasterCommodityID,SupplierNumber,LegalName,TradingName)
                --SELECT DISTINCT -- loc only result no comm
                --        msi.MasterSupplierIdentificationID
                --        ,NULL MasterCommodityID -- lsr.SupplierCommGroupID - removed because the group is irrelevant if not in context of commodity
                --        ,msi.SupplierNumber
                --        ,msd.LegalName
                --        ,msd.TradingName
                --        ,NULL
                --        ,NULL
                --        ,NULL
                --        ,NULL
                --        ,0
                --        ,null
                --                                ,0
                --        ,0
                --        ,NULL TaxStatus
                --        ,NULL RegistrationCode
                --                            ,null Restricted
                --                            ,null Active
                --                            ,null InBusiness
                --    FROM
                --        #LocalitySearchResult lsr --[#LocationSearchResult] lsr
                --                                INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=lsr.SupplierCommGroupID
                --        INNER JOIN [dbo].[MasterSupplierDetail] msd ON msd.[MasterSupplierIdentificationID] = lmsc.[MasterSupplierIdentificationID]
                --                                INNER JOIN MasterSupplierIdentification msi on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
                --                                INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
                    --END
                    --ELSE
                    --BEGIN
                    --        print 'loc bank results only: ln 1502'
            --                INSERT INTO #TotalSearchResult  --(MasterSupplierIdentificationID,MasterCommodityID,SupplierNumber,LegalName,TradingName)
            --SELECT DISTINCT -- loc only result no comm
            --        msi.MasterSupplierIdentificationID
            --        ,NULL MasterCommodityID -- lsr.SupplierCommGroupID - removed because the group is irrelevant if not in context of commodity
            --        ,msi.SupplierNumber
            --       ,msd.LegalName
            --        ,msd.TradingName
            --        ,NULL
            --        ,NULL
            --        ,NULL
            --        ,NULL
            --        ,0
            --        ,null
            --                            ,0
            --        ,0
            --        ,NULL TaxStatus
            --        ,NULL RegistrationCode
            --                            ,null Restricted
            --                            ,null Active
            --                            ,null InBusiness
            --    FROM
            --        #LocalitySearchResult lsr --[#LocationSearchResult] lsr
            --                            INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=lsr.SupplierCommGroupID
            --        INNER JOIN [dbo].[MasterSupplierDetail] msd ON msd.[MasterSupplierIdentificationID] = lmsc.[MasterSupplierIdentificationID]
            --                            INNER JOIN MasterSupplierIdentification msi on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
            --                            INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
            --                            INNER JOIN LinkMasterBankAccount lmb WITH(NOLOCK) ON msi.MasterSupplierIdentificationID = lmb.MasterSupplierIdentificationID
            --                            INNER JOIN MasterBankAccount ba  WITH(NOLOCK) ON lmb.MasterBankAccountID = ba.MasterBankAccountID
            --                            INNER JOIN MDBankVerificationStatus vs  WITH(NOLOCK) ON ba.BankVerificationStatusID = vs.BankVerificationStatusID
            --                        WHERE
            --                            vs.EventCode = 'STATUS_VERIFIED'  AND --'Verification Succeeded'
            --                            vs.IsActive = 1 
            --        END
            --END
                     
------------------------------------------------------------------------------Insert the join between comm and loc
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'somerset','','','','','','','','','','','','' -- should not hit
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','1454' -- should not hit
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', 'somerset','','','','','','','','','','','','1454' --should not hit
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','' -- should not hit
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot', '','','','','','','13282' -- should not hit
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','13282' -- should not hit
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'womens boot', 'paternos','','','','','','13283','','','','','','65' -- should hit
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','patern' -- should not hit because boot not in patern
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'boot','centurion' -- should  hit because boot in centurion

------------------------------loc and comm join when both searched on - join important becuase comm and loc has to be for same group

        --IF (
        --        (LTRIM(RTRIM(@InputLocationSearchPhrase)) != '' and @InputLocationSearchPhrase IS NOT NULL)
        --            or ( @InputDistrictID != '' and @InputDistrictID IS NOT NULL ) 
        --            or ( @InputProvinceID != '' and @InputProvinceID IS NOT NULL ) 
        --            or ( @InputMunicipalityID != '' and @InputMunicipalityID IS NOT NULL ) 
        --            or ( @InputCityID != '' and @InputCityID IS NOT NULL )
        --            or ( @InputSuburbID != '' and @InputSuburbID IS NOT NULL )
        --            )
        --        AND 
        --        (
        --        LTRIM(RTRIM(@InputCommoditySearchPhrase)) != ''
        --        or ( @InputSegmentID != '' and @InputSegmentID IS NOT NULL ) 
        --        or ( @InputfamilyID != '' and @InputfamilyID IS NOT NULL ) 
        --        or ( @InputClassID != '' and @InputClassID IS NOT NULL )
        --        or ( @InputCommodityID != '' and @InputCommodityID IS NOT NULL )
        --        )
        --        BEGIN
        --            IF (@InputHasValidBank = 0)
        --            BEGIN 
        --                    print 'comm and loc join results: ln 1570'
                            --INSERT INTO #TotalSearchResult  --(MasterSupplierIdentificationID,MasterCommodityID,SupplierNumber,LegalName,TradingName)
                            --SELECT DISTINCT
                            --            msi.MasterSupplierIdentificationID
                            --        ,mc.MasterCommodityID SupplierCommGroupID
                            --        ,msi.SupplierNumber
                            --        ,msd.LegalName
                            --        ,msd.TradingName
                            --        ,NULL
                            --        ,NULL
                            --        ,NULL
                            --        ,NULL
                            --        ,0
                            --        ,0
                            --        ,0
                            --        ,0
                            --        ,NULL TaxStatus
                            --        ,NULL RegistrationCode
                            --        ,null Restricted
                            --        ,null Active
                            --        ,null InBusiness
                            --        FROM
                            --            #CommoditySearchResult csr
                            --            INNER JOIN MasterCommodityGroupItem mcgi on csr.CommodityID=mcgi.CommodityID
                            --            INNER JOIN MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupID
                            --            INNER JOIN MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
                            --           INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=mc.MasterCommodityID
                            --            INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=lmsc.MasterSupplierIdentificationID
                            --            INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID
                            --            INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
                            --            INNER JOIN #LocalitySearchResult lsr on lsr.SupplierCommGroupID=mc.MasterCommodityID
                            --        WHERE
                            --            mc.IsActive = 1      
                    --END
                    --ELSE
                    --BEGIN
                        --IF OBJECT_ID('tempdb..#vBanks') IS NOT NULL
                        --    DROP TABLE #vBanks;
                        --    CREATE TABLE #vBanks (MasterSupplierID INT)
                        --    INSERT INTO #vBanks
                        --    SELECT lmb.MasterSupplierIdentificationID FROM 
                        --    LinkMasterBankAccount lmb WITH(NOLOCK)
                        --    INNER JOIN MasterBankAccount ba  WITH(NOLOCK) ON lmb.MasterBankAccountID = ba.MasterBankAccountID 
                        --    INNER JOIN MDBankVerificationStatus vs  WITH(NOLOCK) ON ba.BankVerificationStatusID = vs.BankVerificationStatusID AND vs.EventCode = 'STATUS_VERIFIED'  AND vs.IsActive = 1--'Verification Succeeded'

                            --print 'comm and loc bank results: ln 1606'
           --                 INSERT INTO #TotalSearchResult  --(MasterSupplierIdentificationID,MasterCommodityID,SupplierNumber,LegalName,TradingName)
           --                 SELECT DISTINCT
           --                             msi.MasterSupplierIdentificationID
           --                         ,mc.MasterCommodityID SupplierCommGroupID
           --                         ,msi.SupplierNumber
           --                         ,msd.LegalName
           --                         ,msd.TradingName
           --                         ,NULL
           --                         ,NULL
           --                         ,NULL
           --                         ,NULL
           --                         ,0
           --                         ,0
           --                         ,0
           --                         ,0
           --                         ,NULL TaxStatus
           --                         ,NULL RegistrationCode
           --                         ,null Restricted
           --                         ,null Active
           --                         ,null InBusiness
           --                         FROM
           --                             #CommoditySearchResult csr
           --                             INNER JOIN MasterCommodityGroupItem mcgi on csr.CommodityID=mcgi.CommodityID
           --                             INNER JOIN MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupID
           --                             INNER JOIN MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID AND mc.IsActive = 1
           --                             INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=mc.MasterCommodityID
           --                             INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=lmsc.MasterSupplierIdentificationID
           --                             INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=msd.MasterSupplierIdentificationID 
											--AND EXISTS (SELECT 1 FROM #vBanks B WHERE msi.MasterSupplierIdentificationID = B.MasterSupplierID)
                                                
           --                             --INNER JOIN LinkMasterBankAccount lmb WITH(NOLOCK) ON msi.MasterSupplierIdentificationID = lmb.MasterSupplierIdentificationID
           --                             --INNER JOIN MasterBankAccount ba  WITH(NOLOCK) ON lmb.MasterBankAccountID = ba.MasterBankAccountID 
           --                             --INNER JOIN MDBankVerificationStatus vs  WITH(NOLOCK) ON ba.BankVerificationStatusID = vs.BankVerificationStatusID AND vs.EventCode = 'STATUS_VERIFIED'  AND vs.IsActive = 1--'Verification Succeeded'

           --                             INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
           --                             INNER JOIN #LocalitySearchResult lsr on lsr.SupplierCommGroupID=mc.MasterCommodityID

                                                

                --    END    
                --END

------------------------------------------------------------------------update if supplier has local address

-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','bela' -- hit on comm and loc L5 and localaddress
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','gau' -- hit on comm and loc L5 and localaddress
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','cent' -- hit on comm and loc L5 and localaddress
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','' -- hit on comm and loc L5 and localaddress
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','','','','','','','13283','','','','','','65' -- commwandid l4 locwordandid l1 nwwordandid l2 pwwordandid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','','','','','','','','','','','','','21293' -- commwandid l4 locwordandid l1 nwwordandid l2 pwwordandid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel','moreleta','','','','','','','','','','','','','','1'

-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','42','','','','','','1' -- district
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','9','','','','','1' --       locid l1 nwid l2 pwid 
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','176','','' -- mun
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','11390','' -- city
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','9424' -- Karoo Hoogland NU l2
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','14198','','1'  -- la lucia nwid l2 locid l4
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','1275' -- nwid l2 pwid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','','','','','','','','','','65','','1' --       locid l1 nwid l2 pwid l3

------------------------------update address if loc phrase

--IF @InputLocationSearchPhrase !=''
--BEGIN

--UPDATE
--        #TotalSearchResult
--    SET
--        #TotalSearchResult.LocalAddress = 1
--    FROM
--                    CONTAINSTABLE([vFTSMDLocalityXML], ( [FullLocalityName] ), @LocalLocationSearchPhrase) AS KEY_TBL
--        INNER JOIN [vFTSMDLocalityXML] AS FT_TBL ON FT_TBL.WardID = KEY_TBL.[KEY] 
--                    inner join MasterAddress ma on ma.SuburbID=FT_TBL.SuburbID
--                    inner join LinkMasterSupplierAddress lma on lma.MasterAddressID=ma.MasterAddressID
--                    INNER JOIN #TotalSearchResult tsr on lma.MasterSupplierID = tsr.MasterSupplierIdentificationID

--END
                           
--------------------------------update address if loc ids

--IF ( ( @InputDistrictID != '' AND @InputDistrictID IS NOT NULL ) 
--        OR ( @InputProvinceID != '' AND @InputProvinceID IS NOT NULL ) 
--        OR ( @InputMunicipalityID != '' AND @InputMunicipalityID IS NOT NULL ) 
--        OR ( @InputCityID != '' AND @InputCityID IS NOT NULL ) 
--        OR ( @InputSuburbID != '' AND @InputSuburbID IS NOT NULL ) )
--BEGIN
----SELECT 'LOCAL ADDRESS'
--UPDATE
--        #TotalSearchResult
--    SET
--        #TotalSearchResult.LocalAddress = 1
--    FROM
--                    MasterAddress ma
--                    inner join LinkMasterSupplierAddress lmsa on lmsa.MasterAddressID=ma.MasterAddressID
--                    inner join #TotalSearchResult tsr on tsr.MasterSupplierIdentificationID=lmsa.MasterSupplierID
--                WHERE
--                    CountryID=249 --only check local addresses
--                    and 
--                    (
--                    ( ( ( @InputDistrictID != '' OR @InputDistrictID IS NOT NULL ) AND ( ma.[DistrictID] IN ( SELECT IDs FROM @DistrictIDs ) ) ) ) 
--                    or ( ( ( @InputProvinceID != '' OR @InputProvinceID IS NOT NULL ) AND ( ma.[ProvinceID] IN ( SELECT IDs FROM @ProvinceIDs ) ) )) 
--                    or ( ( ( @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL ) AND ( ma.[MunicipalityID] IN ( SELECT IDs FROM  @MunicipalityIDs ) ) )  ) 
--                    or ( ( ( @InputCityID != '' OR @InputCityID IS NOT NULL ) AND ( ma.[CityID] IN ( SELECT IDs FROM @CityIDs ) ) ) ) 
--                    or ( ( ( @InputSuburbID != '' OR @InputSuburbID IS NOT NULL ) AND ( ma.[SuburbID] IN ( SELECT IDs FROM @SuburbIDs ) ) ) ) 
--                    )
                           
--END

--select count(*) from #TotalSearchResult
-- EXEC dbo.[FTSGetSearchResultsInclName] '', '', '','','','32','','','' --  segmentid
       
------------------------------------------------------------------------update tax status

-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','bela' -- hit on comm and loc L5 and localaddress
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','' -- hit on comm and loc L5 and localaddress
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','','','','','','','13283','','','','','','65' -- commwandid l4 locwordandid l1 nwwordandid l2 pwwordandid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'catering','','','','','','','','','','','','','21293' -- commwandid l4 locwordandid l1 nwwordandid l2 pwwordandid l3
-- EXEC dbo.[FTSGetSearchResultsInclName] '', 'travel',''

    --UPDATE
    --        #TotalSearchResult
    --    SET
    --        #TotalSearchResult.TaxStatus = MasterTaxSub.IsValidCertificate
    --    FROM
    --                #TotalSearchResult r
    --                outer apply
    --                (
    --                        select top 1 mt.IsValidCertificate from LinkMasterSupplierTax lmst
    --                        inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
    --                        where lmst.MasterSupplierID=r.MasterSupplierIdentificationID
    --                        order by mt.LastValidationDate desc
    --                ) MasterTaxSub
                                                       
------------------------------------------------------------------------update active status

--UPDATE
--        #TotalSearchResult
--    SET
--        #TotalSearchResult.Active = msi.IsActive
--    FROM
--                    #TotalSearchResult r
--                    inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = r.MasterSupplierIdentificationID 
--                    INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
                           
------------------------------------------------------------------------update inbusiness status

--UPDATE
--        #TotalSearchResult
--    SET
--        #TotalSearchResult.InBusiness = msd.BusinessStatusID
--    FROM
--                    #TotalSearchResult r
--                    inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = r.MasterSupplierIdentificationID 

------------------------------------------------------------------------update restricted
        --update all to 0

--UPDATE
--        #TotalSearchResult
--    SET
--        #TotalSearchResult.Restricted = 0
--    FROM
--                    #TotalSearchResult r

--        --update restr to 1
--UPDATE
--        #TotalSearchResult
--    SET
--        #TotalSearchResult.Restricted = 1
--    FROM
--                    #TotalSearchResult r
--                    inner join LinkMasterSupplierSupplierFlag lmsf on lmsf.MasterSupplierIdentificationID = r.MasterSupplierIdentificationID 
--                    inner join MasterSupplierFlag msf on msf.MasterSupplierFlagID=lmsf.MasterSupplierFlagID
--                    where msf.SupplierFlagTypeID = 2 and msf.Value = 'true'

------------------------------------------------------------------------update contact info for those with preferred contact

--UPDATE
--        #TotalSearchResult
--    SET
--        #TotalSearchResult.Name = mc.name
--        ,#TotalSearchResult.Surname = mc.surname
--        ,#TotalSearchResult.EmailAddress = mc.emailaddress
--        ,#TotalSearchResult.CellPhoneNumber = mc.cellphonenumber
--    FROM
--        #TotalSearchResult r
--        INNER JOIN [dbo].[LinkMasterSupplierContact] lmsc ON lmsc.[MasterSupplierID] = r.[MasterSupplierIdentificationID]
--        INNER JOIN [dbo].[MasterContact] mc ON mc.[MasterContactID] = lmsc.[MasterContactID]
--    WHERE
--        mc.[IsPreferred] = 1

------------------------------------------------------------------------upate contact info for those without preferred contacts

--UPDATE
--        #TotalSearchResult
--    SET
--        #TotalSearchResult.Name = mc.name
--        ,#TotalSearchResult.Surname = mc.surname
--        ,#TotalSearchResult.EmailAddress = mc.emailaddress
--        ,#TotalSearchResult.CellPhoneNumber = mc.cellphonenumber
--    FROM
--        #TotalSearchResult r
--        INNER JOIN [dbo].[LinkMasterSupplierContact] lmsc ON r.[MasterSupplierIdentificationID] = lmsc.[MasterSupplierID]
--        INNER JOIN [dbo].[MasterContact] mc ON mc.[MasterContactID] = lmsc.[MasterContactID]
--    WHERE
--        mc.[MasterContactID] IN (
--    -- gets master contact (the lowest ID nr - created first) for the master records that does not have preferred contacts
--        SELECT
--                MIN(mc.[MasterContactID]) MasterContactID
--            FROM
--                [dbo].[MasterSupplierIdentification] m
--                                    INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = m.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
--                INNER JOIN [dbo].[LinkMasterSupplierContact] lmsc ON lmsc.[MasterSupplierID] = m.[MasterSupplierIdentificationID]
--                INNER JOIN [dbo].[MasterContact] mc ON mc.[MasterContactID] = lmsc.[MasterContactID]
--            WHERE
--                m.[MasterSupplierIdentificationID] NOT IN (
--                -- gets all the master records that has a preferred contact
--                SELECT
--                        msi.[MasterSupplierIdentificationID]
--                    FROM
--                        [dbo].[MasterSupplierIdentification] msi
--                                                INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
--                        INNER JOIN [dbo].[LinkMasterSupplierContact] lmsc ON lmsc.[MasterSupplierID] = msi.[MasterSupplierIdentificationID]
--                        INNER JOIN [dbo].[MasterContact] mc ON mc.[MasterContactID] = lmsc.[MasterContactID]
--                    WHERE
--                        mc.[IsPreferred] = 1 )
--            GROUP BY
--                lmsc.[MasterSupplierID] )

------------------------------------------------------------------------update tax

--       UPDATE
--               #TotalSearchResult
--           SET
--               #TotalSearchResult.TaxStatus = mt.[IsValidCertificate]
--           FROM
--               #TotalSearchResult r
--               INNER JOIN [dbo].[LinkMasterSupplierTax] lmst ON lmst.[MasterSupplierID] = r.mastersupplieridentificationid
--               INNER JOIN [dbo].[MasterTax] mt ON mt.[MasterTaxID] = lmst.[MasterTaxID]

-------------------------------------------------------------------------------Update unique reg code

--UPDATE
--        #TotalSearchResult
--    SET
--        #TotalSearchResult.RegistrationCode = msi.SupplierRegistrationSecurityNumber
--    FROM
--        #TotalSearchResult r
--        INNER JOIN [dbo].[MasterSupplierIdentification] msi ON msi.[MasterSupplierIdentificationID] = r.mastersupplieridentificationid
--                    INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
                                         
---------------------------------------------------------------------------------------------------------------------------------------Filter Temp tables





----Commodities only
--							SELECT DISTINCT 
--								msi.MasterSupplierIdentificationID
--								,mc.MasterCommodityID
--                                    ,msi.SupplierNumber
--                                    ,msd.LegalName
--                                    ,msd.TradingName
--							into #t1
--							FROM
--								#CommoditySearchResult csr
--								INNER JOIN MasterCommodityGroupItem mcgi on csr.CommodityID=mcgi.CommodityID
--								INNER JOIN MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupID
--								INNER JOIN MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
--								INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=mc.MasterCommodityID
--								INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID=lmsc.MasterSupplierIdentificationID
--								INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=lmsc.MasterSupplierIdentificationID
--									--AND msi.SupplierStateID=1
--								INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
--							WHERE
--								mc.IsActive = 1 
--								--@LocVar=0
--								and 
--								(
--									LTRIM(RTRIM(@InputCommoditySearchPhrase)) != ''
--									OR @InputCommoditySearchPhrase IS NOT NULL 
--									OR @InputCommodityID != ''
--									OR @InputCommodityID IS NOT NULL
--									OR @InputClassID != ''
--									OR @InputClassID IS NOT NULL
--									OR @InputFamilyID != ''
--									OR @InputFamilyID IS NOT NULL
--									OR @InputSegmentID != ''
--									OR @InputSegmentID IS NOT NULL
--								) 
--								and
--								(
--									(LTRIM(RTRIM(@InputLocationSearchPhrase)) = '' OR @InputLocationSearchPhrase IS NULL)
--									AND (@InputSuburbID = '' OR @InputSuburbID IS NULL)
--									AND (@InputCityID = '' OR @InputCityID IS NULL)
--									AND (@InputMunicipalityID = '' OR @InputMunicipalityID IS NULL)
--									AND (@InputDistrictID = '' OR @InputDistrictID IS NULL)
--									AND (@InputProvinceID = '' OR @InputProvinceID IS NULL)
--								)

------select count(*), 'tot' from #t1







IF OBJECT_ID('tempdb..#BBBEEStatusLevels') IS NOT NULL
BEGIN
        DROP TABLE #BBBEEStatusLevels
END           
CREATE TABLE #BBBEEStatusLevels (MasterSupplierIdentificationID INT)
       
IF OBJECT_ID('tempdb..#PPPFAEnterprises') IS NOT NULL
BEGIN
        DROP TABLE #PPPFAEnterprises
END           
CREATE TABLE #PPPFAEnterprises (MasterSupplierIdentificationID INT)
       
IF OBJECT_ID('tempdb..#PPPFADemographics') IS NOT NULL
BEGIN
        DROP TABLE #PPPFADemographics
END           
CREATE TABLE #PPPFADemographics (MasterSupplierIdentificationID INT)

---------------------------------------------------------------------------------------------------------------------------------------PPPFA with Status Level
              
IF ( @InputSupplierBBBEELevel IS NOT NULL AND @InputSupplierBBBEELevel != '' AND @InputSupplierBBBEELevel != '0,0') -- Abram Mmako Story number:7618 -- was ((@InputEntTypeEME = 0 AND @InputEntTypeQSE = 0) AND @InputSupplierBBBEELevel IS NOT NULL AND @InputSupplierBBBEELevel != '' AND @InputSupplierBBBEELevel != '0,0')
BEGIN
        PRINT 'getting: pppfa with status level'
        --1) Get all suppliers that fall under the selected bbbee status levels that are within the #TotalSearchResult table
        INSERT INTO #BBBEEStatusLevels           
        SELECT DISTINCT
                lmsbd.MasterSupplierIdentificationID
        FROM LinkMasterSupplierBBBEEDetails lmsbd --ON r.MasterSupplierIdentificationID = lmsbd.MasterSupplierIdentificationID
        INNER JOIN MasterBBBEEDetails mb ON mb.MasterBBBEEDetailsID = lmsbd.MasterBBBEEDetailsID
        INNER JOIN dbo.FnSplit(@InputSupplierBBBEELevel,',') fn ON mb.BBBEEStatusLevelOfContributorID = CAST(fn.[Value] AS INT)
		AND mb.BBBEEStatusLevelOfContributorID != 0 --Exclude NON APPLICABLE
END

---------------------------------------------------------------------------------------------------------------------------------------PPPFA with Enterprise Type

IF ((@InputEntTypeEME = 1 OR @InputEntTypeQSE = 1 or @InputEntTypeGE = 1) or (@UsePPPFAFilters = 1) or ( @InputSupplierBBBEELevel IS NOT NULL AND @InputSupplierBBBEELevel != '' AND @InputSupplierBBBEELevel != '0,0') or (@InputOwnership51Perc = 1) or (@InputOwnership51PercAtleast = 1)) -- Abram Mmako Story number:7618  --was ((@InputEntTypeEME = 1 OR @InputEntTypeQSE = 1) AND (@InputSupplierBBBEELevel IS NULL OR @InputSupplierBBBEELevel = '' OR @InputSupplierBBBEELevel = '0,0'))
BEGIN 
		IF (@InputOwnership51Perc = 1) -- Abram Mmako Story number:7618
		BEGIN 
        PRINT 'getting: pppfa with enterprise type with at least 51% black ownership'
                INSERT INTO #PPPFAEnterprises            
                SELECT DISTINCT
                    msd.MasterSupplierIdentificationID
                FROM MasterSupplierDetail msd --ON r.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID 
                INNER JOIN MDBBBEETotalAnnualTurnover d ON d.TotalAnnualTurnoverID = msd.TotalAnnualTurnoverID
                INNER JOIN MDBBBEEEnterpriseType c ON c.EnterpriseTypeID = d.TotalAnnualTurnoverID
                INNER JOIN LinkMasterSupplierOwnership lmso ON msd.MasterSupplierIdentificationID = lmso.MasterSupplierID
                INNER JOIN MasterOwnership mo ON lmso.MasterOwnershipID = mo.MasterOwnershipID  AND (mo.IDTypeID = 1 or mo.IDTypeID = 12) -- We only intrested in SAID ownership, NOT foreigners 
                WHERE
                (
                    (	((@InputEntTypeEME = 1 AND c.Code = 'EME'))
						OR
						((@InputEntTypeQSE = 1 AND c.Code = 'QSE'))
						OR
						((@InputEntTypeGE = 1 AND c.Code = 'GEN')) 
						OR
						((@InputEntTypeGE = 0 and @InputEntTypeQSE = 0 and @InputEntTypeEME = 0))
					)
					AND 
					(	mo.EthnicGroupID = 1 OR mo.EthnicGroupID = 3 OR  mo.EthnicGroupID = 2 )  
                )     
                GROUP BY msd.MasterSupplierIdentificationID
                HAVING SUM(mo.OwnershipPercentage)>=50.5
				OPTION(RECOMPILE)
		END
		else
		IF (@InputOwnership51PercAtleast = 1) -- Abram Mmako Story number:7618
		BEGIN 
        PRINT 'getting: pppfa with enterprise type with at least 51%'
                INSERT INTO #PPPFAEnterprises            
                SELECT DISTINCT
                    msd.MasterSupplierIdentificationID
                FROM MasterSupplierDetail msd --ON r.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID 
                INNER JOIN MDBBBEETotalAnnualTurnover d ON d.TotalAnnualTurnoverID = msd.TotalAnnualTurnoverID
                INNER JOIN MDBBBEEEnterpriseType c ON c.EnterpriseTypeID = d.TotalAnnualTurnoverID
                INNER JOIN LinkMasterSupplierOwnership lmso ON msd.MasterSupplierIdentificationID = lmso.MasterSupplierID
                INNER JOIN MasterOwnership mo ON lmso.MasterOwnershipID = mo.MasterOwnershipID  AND (mo.IDTypeID = 1 or mo.IDTypeID = 12) -- We only intrested in SAID ownership, NOT foreigners 
                WHERE
                (
                    (	((@InputEntTypeEME = 1 AND c.Code = 'EME'))
						OR
						((@InputEntTypeQSE = 1 AND c.Code = 'QSE'))
						OR
						((@InputEntTypeGE = 1 AND c.Code = 'GEN'))
						OR
						((@InputEntTypeGE = 0 and @InputEntTypeQSE = 0 and @InputEntTypeEME = 0))  
					)
					--AND 
					--(	mo.EthnicGroupID = 1 OR mo.EthnicGroupID = 3 OR  mo.EthnicGroupID = 2 )  
                )     
                GROUP BY msd.MasterSupplierIdentificationID
                HAVING SUM(mo.OwnershipPercentage)>=50.5
				OPTION(RECOMPILE)
		END
		else
        --1) Get all EME,QSE & GE suppliers
        IF ((@InputEntTypeEME = 1 OR @InputEntTypeQSE = 1 or @InputEntTypeGE = 1)) -- Abram Mmako Story number:7618
        BEGIN 
        PRINT 'getting: pppfa with enterprise type'
              INSERT INTO #PPPFAEnterprises            
                SELECT DISTINCT
                    msd.MasterSupplierIdentificationID
                FROM MasterSupplierDetail msd --ON --r.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID 
                INNER JOIN MDBBBEETotalAnnualTurnover d ON d.TotalAnnualTurnoverID = msd.TotalAnnualTurnoverID
                INNER JOIN MDBBBEEEnterpriseType c ON c.EnterpriseTypeID = d.TotalAnnualTurnoverID
                WHERE 
                (
                    ((@InputEntTypeEME = 1 AND c.Code = 'EME'))
                    OR
                    ((@InputEntTypeQSE = 1 AND c.Code = 'QSE')) 
					OR
                    ((@InputEntTypeGE = 1 AND c.Code = 'GEN')) 
					
                )
				OPTION(RECOMPILE)
        END
		else
        IF ((@UsePPPFAFilters = 1)) -- Abram Mmako Story number:7618
        BEGIN 
        PRINT 'getting: pppfa with enterprise type'
              INSERT INTO #PPPFAEnterprises            
                SELECT DISTINCT
                    msd.MasterSupplierIdentificationID
                FROM MasterSupplierDetail msd --ON --r.MasterSupplierIdentificationID = msd.MasterSupplierIdentificationID 
                INNER JOIN MDBBBEETotalAnnualTurnover d ON d.TotalAnnualTurnoverID = msd.TotalAnnualTurnoverID
                INNER JOIN MDBBBEEEnterpriseType c ON c.EnterpriseTypeID = d.TotalAnnualTurnoverID
     --           WHERE 
     --           (
     --               ((@InputEntTypeEME = 1 AND c.Code = 'EME'))
     --               OR
     --               ((@InputEntTypeQSE = 1 AND c.Code = 'QSE')) 
					--OR
     --               ((@InputEntTypeGE = 1 AND c.Code = 'GEN')) 
					--OR
					--(@UsePPPFAFilters = 1)
     --           )
				OPTION(RECOMPILE)
        END


        --2) Get ownership makup based on supplier demographics
        IF (@UsePPPFAFilters = 1 AND @InputDemographicOperator = 'AND')
        BEGIN 
                PRINT 'using operator AND'
                INSERT INTO #PPPFADemographics
                SELECT DISTINCT
                    pppent.MasterSupplierIdentificationID
                FROM #PPPFAEnterprises pppent
                INNER JOIN LinkMasterSupplierOwnership lmso ON pppent.MasterSupplierIdentificationID = lmso.MasterSupplierID
                INNER JOIN MasterOwnership mo ON lmso.MasterOwnershipID = mo.MasterOwnershipID  AND (mo.IDTypeID = 1 or mo.IDTypeID = 12)-- We only intrested in SAID ownership, NOT foreigners 
                INNER JOIN MDGender mdgen ON mo.GenderID = mdgen.GenderID
                INNER JOIN MDEthnicGroup mde ON mde.EthnicGroupID=mo.EthnicGroupID AND mde.IsDesignatedBBBEEGroup = 1 or (@InputOwnership51PercAtleast = 1) -- only Black Group when @InputOwnership51PercAtleast = 0 -- Abram Mmako story:7618
                INNER JOIN MasterSupplierDetail msd ON lmso.MasterSupplierID = msd.MasterSupplierIdentificationID
                INNER JOIN MDSupplierSubClassification mdssc ON msd.SupplierSubClassificationID = mdssc.SupplierSubClassificationID
                WHERE
                (
                    --Filters
                    (
                            ----black
                            --(
                            --     mde.IsDesignatedBBBEEGroup = 1
                            --)
                            --AND
                            -- Women
                            (
                                    (@InputHasWomen = 1 AND mdgen.EventCode = 'GENDER_FEMALE') OR
                                    (@InputHasWomen = 0)
                            )
                            -- Cooperative
                            AND
                            (
                                    (@InputFormedCooperative = 1 AND mdssc.EventCode IN 
                                    (
                                        'PRIMARY_COOPERATIVE',     
                                        'SECONDARY_COOPERATIVE',
                                        'TERTIARY_COOPERATIVE'
                                    )) OR
                                    (@InputFormedCooperative = 0)
                            )
                            -- Rural/Township/Underdeveloped
                            AND
                            (

                                    (@InputLivingAreaRTU = 1 AND LMSO.MasterOwnershipID IN
                                            (
                                                SELECT MO2.MasterOwnershipID
                                                FROM MasterOwnership MO2
                                                INNER JOIN MDSuburb MDS2 ON MDS2.SuburbID=MO2.SuburbID
                                                WHERE MO2.MasterOwnershipID=MO.MasterOwnershipID AND (MDS2.Township=1 OR MDS2.Rural=1)
                                            )
                                    )OR
                                    (@InputLivingAreaRTU = 0)

                            )
                            -- Youth
                            AND
                            (
                                    (@InputHasYouth = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_YOUTH'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) OR
                                    (@InputHasYouth = 0)
                            )
                            -- Disabled
                            AND
                            (
                                    (@InputHasDisability = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_PEOPLE_DISABLED'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) OR
                                    (@InputHasDisability = 0)
                            )
                            -- Militarty Vets
                            AND
                            (
                                    (@InputHasMilitaryVets = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_MILITARY_VETERANS'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) OR
                                    (@InputHasMilitaryVets = 0)
                            )
                    )
                )
                GROUP BY pppent.MasterSupplierIdentificationID
                HAVING (SUM(mo.OwnershipPercentage)>=50.5 AND (@InputOwnership51PercAtleast = 1 or @InputOwnership51Perc = 1)) -- Abram Mmako Story Number:7618
				       or (@InputOwnership51PercAtleast = 0 and @InputOwnership51Perc = 0) -- Abram Mmako Story Number:7618
				OPTION(RECOMPILE)
        END
        ELSE          
        IF (@UsePPPFAFilters = 1 AND @InputDemographicOperator = 'OR')
        BEGIN 
                PRINT 'using operator OR'
                INSERT INTO #PPPFADemographics
                SELECT DISTINCT
                    pppent.MasterSupplierIdentificationID
                FROM #PPPFAEnterprises pppent
                INNER JOIN LinkMasterSupplierOwnership lmso ON pppent.MasterSupplierIdentificationID = lmso.MasterSupplierID
                INNER JOIN MasterOwnership mo ON lmso.MasterOwnershipID = mo.MasterOwnershipID  AND (mo.IDTypeID = 1 or mo.IDTypeID = 12) -- We only intrested in SAID ownership, NOT foreigners 
                INNER JOIN MDGender mdgen ON mo.GenderID = mdgen.GenderID
                INNER JOIN MDEthnicGroup mde ON mde.EthnicGroupID=mo.EthnicGroupID AND mde.IsDesignatedBBBEEGroup = 1 or (@InputOwnership51PercAtleast = 1) -- only Black Group when @InputOwnership51PercAtleast = 0 -- Abram Mmako story:7618
                INNER JOIN MasterSupplierDetail msd ON lmso.MasterSupplierID = msd.MasterSupplierIdentificationID
                INNER JOIN MDSupplierSubClassification mdssc ON msd.SupplierSubClassificationID = mdssc.SupplierSubClassificationID
                WHERE
                (

                    ------black
                    --(
                    --     mde.IsDesignatedBBBEEGroup = 1
                    --)
                    --AND
                    --Filters
                    (

                            -- Women
                            (
                                    (@InputHasWomen = 1 AND mdgen.EventCode = 'GENDER_FEMALE')
                            )
                            -- Cooperative
                            OR
                            (
                                    (@InputFormedCooperative = 1 AND mdssc.EventCode IN 
                                    (
                                        'PRIMARY_COOPERATIVE',     
                                        'SECONDARY_COOPERATIVE',
                                        'TERTIARY_COOPERATIVE'
                                    ))
                            )
                            -- Rural/Township/Underdeveloped
                            OR
                            (

                                    (@InputLivingAreaRTU = 1 AND LMSO.MasterOwnershipID IN
                                            (
                                                SELECT MO2.MasterOwnershipID
                                                FROM MasterOwnership MO2
                                                INNER JOIN MDSuburb MDS2 ON MDS2.SuburbID=MO2.SuburbID
                                                WHERE MO2.MasterOwnershipID=MO.MasterOwnershipID AND (MDS2.Township=1 OR MDS2.Rural=1)
                                            )
                                    )

                            )
                            -- Youth
                            OR
                            (
                                    (@InputHasYouth = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_YOUTH'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) 
                            )
                            -- Disabled
                            OR
                            (
                                    (@InputHasDisability = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_PEOPLE_DISABLED'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) 
                            )
                            -- Militarty Vets
                            OR
                            (
                                    (@InputHasMilitaryVets = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_MILITARY_VETERANS'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) 
                            )
                    )
                )
                GROUP BY pppent.MasterSupplierIdentificationID
                HAVING (SUM(mo.OwnershipPercentage)>=50.5 AND (@InputOwnership51PercAtleast = 1 or @InputOwnership51Perc = 1)) -- Abram Mmako Story Number:7618
				       or (@InputOwnership51PercAtleast = 0 and @InputOwnership51Perc = 0) -- Abram Mmako Story Number:7618
				OPTION(RECOMPILE)
        END
        ELSE
		IF (@UsePPPFAFilters = 1) -- Abram Mmako Story Number:7618
		BEGIN
                PRINT 'NOT using operator'
                INSERT INTO #PPPFADemographics
                SELECT DISTINCT
                    pppent.MasterSupplierIdentificationID
                FROM #PPPFAEnterprises pppent
                INNER JOIN LinkMasterSupplierOwnership lmso ON pppent.MasterSupplierIdentificationID = lmso.MasterSupplierID
                INNER JOIN MasterOwnership mo ON lmso.MasterOwnershipID = mo.MasterOwnershipID  AND (mo.IDTypeID = 1 or mo.IDTypeID = 12)-- We only intrested in SAID ownership, NOT foreigners 
                INNER JOIN MDGender mdgen ON mo.GenderID = mdgen.GenderID
                INNER JOIN MDEthnicGroup mde ON mde.EthnicGroupID=mo.EthnicGroupID   -- only Black Group when @InputOwnership51PercAtleast = 0 -- Abram Mmako story:7618
                INNER JOIN MasterSupplierDetail msd ON lmso.MasterSupplierID = msd.MasterSupplierIdentificationID
                INNER JOIN MDSupplierSubClassification mdssc ON msd.SupplierSubClassificationID = mdssc.SupplierSubClassificationID
                WHERE
                (
                    --Filters
                    (
                            ----black
                            --(
                            --     mde.IsDesignatedBBBEEGroup = 1
                            --)
                            --AND
                            -- Women
                            (
                                    (@InputHasWomen = 1 AND mdgen.EventCode = 'GENDER_FEMALE') OR
                                    (@InputHasWomen = 0)
                            )
                            -- Cooperative
                            AND
                            (
                                    (@InputFormedCooperative = 1 AND mdssc.EventCode IN 
                                    (
                                        'PRIMARY_COOPERATIVE',     
                                        'SECONDARY_COOPERATIVE',
                                        'TERTIARY_COOPERATIVE'
                                    )) OR
                                    (@InputFormedCooperative = 0)
                            )
                            -- Rural/Township/Underdeveloped
                            AND
                            (

                                    (@InputLivingAreaRTU = 1 AND LMSO.MasterOwnershipID IN
                                            (
                                                SELECT MO2.MasterOwnershipID
                                                FROM MasterOwnership MO2
                                                INNER JOIN MDSuburb MDS2 ON MDS2.SuburbID=MO2.SuburbID
                                                WHERE MO2.MasterOwnershipID=MO.MasterOwnershipID AND (MDS2.Township=1 OR MDS2.Rural=1)
                                            )
                                    )OR
                                    (@InputLivingAreaRTU = 0)

                            )
                            -- Youth
                            AND
                            (
                                    (@InputHasYouth = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_YOUTH'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) OR
                                    (@InputHasYouth = 0)
                            )
                            -- Disabled
                            AND
                            (
                                    (@InputHasDisability = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_PEOPLE_DISABLED'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) OR
                                    (@InputHasDisability = 0)
                            )
                            -- Militarty Vets
                            AND
                            (
                                    (@InputHasMilitaryVets = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_MILITARY_VETERANS'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) OR
                                    (@InputHasMilitaryVets = 0)
                            )
							AND (((@InputOwnership51Perc = 1) and mde.IsDesignatedBBBEEGroup = 1)
							       OR (@InputOwnership51Perc = 0 OR @InputOwnership51PercAtleast = 0)
								 ) 
                    )
                )
                GROUP BY pppent.MasterSupplierIdentificationID
                HAVING ((SUM(mo.OwnershipPercentage)>=50.5 AND (@InputOwnership51PercAtleast = 1 or @InputOwnership51Perc = 1)) -- Abram Mmako Story Number:7618
				       or (@InputOwnership51PercAtleast = 0 and @InputOwnership51Perc = 0)) -- Abram Mmako Story Number:7618
				OPTION(RECOMPILE)
		END
        ELSE
		IF (@InputEntTypeGE = 1 or @InputEntTypeQSE = 1 or @InputEntTypeEME = 1) -- Abram Mmako Story Number:7618
		BEGIN
                PRINT 'NOT using operator'
                INSERT INTO #PPPFADemographics
                SELECT DISTINCT
                    pppent.MasterSupplierIdentificationID
                FROM #PPPFAEnterprises pppent
                INNER JOIN LinkMasterSupplierOwnership lmso ON pppent.MasterSupplierIdentificationID = lmso.MasterSupplierID
                INNER JOIN MasterOwnership mo ON lmso.MasterOwnershipID = mo.MasterOwnershipID  --AND (mo.IDTypeID = 1 or mo.IDTypeID = 12) -- We only intrested in SAID ownership, NOT foreigners 
                INNER JOIN MDGender mdgen ON mo.GenderID = mdgen.GenderID
                INNER JOIN MDEthnicGroup mde ON mde.EthnicGroupID=mo.EthnicGroupID   -- only Black Group when @InputOwnership51PercAtleast = 0 -- Abram Mmako story:7618
                INNER JOIN MasterSupplierDetail msd ON lmso.MasterSupplierID = msd.MasterSupplierIdentificationID
                INNER JOIN MDSupplierSubClassification mdssc ON msd.SupplierSubClassificationID = mdssc.SupplierSubClassificationID
                WHERE
                (
                    --Filters
                    (
                            ----black
                            --(
                            --     mde.IsDesignatedBBBEEGroup = 1
                            --)
                            --AND
                            -- Women
                            (
                                    (@InputHasWomen = 1 AND mdgen.EventCode = 'GENDER_FEMALE') OR
                                    (@InputHasWomen = 0)
                            )
                            -- Cooperative
                            AND
                            (
                                    (@InputFormedCooperative = 1 AND mdssc.EventCode IN 
                                    (
                                        'PRIMARY_COOPERATIVE',     
                                        'SECONDARY_COOPERATIVE',
                                        'TERTIARY_COOPERATIVE'
                                    )) OR
                                    (@InputFormedCooperative = 0)
                            )
                            -- Rural/Township/Underdeveloped
                            AND
                            (

                                    (@InputLivingAreaRTU = 1 AND LMSO.MasterOwnershipID IN
                                            (
                                                SELECT MO2.MasterOwnershipID
                                                FROM MasterOwnership MO2
                                                INNER JOIN MDSuburb MDS2 ON MDS2.SuburbID=MO2.SuburbID
                                                WHERE MO2.MasterOwnershipID=MO.MasterOwnershipID AND (MDS2.Township=1 OR MDS2.Rural=1)
                                            )
                                    )OR
                                    (@InputLivingAreaRTU = 0)

                            )
                            -- Youth
                            AND
                            (
                                    (@InputHasYouth = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_YOUTH'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) OR
                                    (@InputHasYouth = 0)
                            )
                            -- Disabled
                            AND
                            (
                                    (@InputHasDisability = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_PEOPLE_DISABLED'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) OR
                                    (@InputHasDisability = 0)
                            )
                            -- Militarty Vets
                            AND
                            (
                                    (@InputHasMilitaryVets = 1 AND lmso.MasterOwnershipID IN
                                        (
                                                SELECT MO.MasterOwnershipID
                                                FROM 
                                                LinkMasterSupplierOwnership lmso2
                                                INNER JOIN MasterOwnership mo2 ON lmso2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN LinkMasterOwnershipDemographics lmsod2 ON lmsod2.MasterOwnershipID = mo2.MasterOwnershipID
                                                INNER JOIN MDDemographics mddem2 ON lmsod2.DemographicsID = mddem2.DemographicsID
                                                WHERE mddem2.EventCode = 'DEM_MILITARY_VETERANS'
                                                AND mo2.MasterOwnershipID = mo.MasterOwnershipID
                                        )
                                    ) OR
                                    (@InputHasMilitaryVets = 0)
                            )
							AND (((@InputOwnership51Perc = 1) and mde.IsDesignatedBBBEEGroup = 1)
							       OR (@InputOwnership51Perc = 0 OR @InputOwnership51PercAtleast = 0)
								 ) 
                    )
                )
                GROUP BY pppent.MasterSupplierIdentificationID
                HAVING ((SUM(mo.OwnershipPercentage)>=50.5 AND (@InputOwnership51PercAtleast = 1 or @InputOwnership51Perc = 1)) -- Abram Mmako Story Number:7618
				       or (@InputOwnership51PercAtleast = 0 and @InputOwnership51Perc = 0)) -- Abram Mmako Story Number:7618
				OPTION(RECOMPILE)
		END		ELSE
		IF (@UsePPPFAFilters = 0 and (@InputEntTypeGE = 0 or @InputEntTypeQSE = 0 or @InputEntTypeEME = 0))
        BEGIN         
                PRINT 'not using operator'
                INSERT INTO #PPPFADemographics
                SELECT DISTINCT
                    pppent.MasterSupplierIdentificationID
                FROM #PPPFAEnterprises pppent
                INNER JOIN LinkMasterSupplierOwnership lmso ON pppent.MasterSupplierIdentificationID = lmso.MasterSupplierID
                INNER JOIN MasterOwnership mo ON lmso.MasterOwnershipID = mo.MasterOwnershipID
        END           
END

--select * from #PPPFAEnterprises order by MasterSupplierIdentificationID
--select * from #PPPFADemographics order by MasterSupplierIdentificationID
---------------------------------------------------------------------------------------------------------------------------------------RESULTS
       
--DECLARE @LocVar BIT;-- = 'false'
--SELECT @LocVar=0;
----GO

--SET @LocVar = case when (LTRIM(RTRIM(@InputLocationSearchPhrase)) != '')
--					AND (@InputLocationSearchPhrase IS NOT NULL )
--					AND @InputSuburbID != ''
--					AND @InputSuburbID IS NOT NULL
--					AND @InputCityID != ''
--					AND @InputCityID IS NOT NULL
--					AND @InputMunicipalityID != ''
--					AND @InputMunicipalityID IS NOT NULL
--					AND @InputDistrictID != ''
--					AND @InputDistrictID IS NOT NULL
--					AND @InputProvinceID != ''
--					AND @InputProvinceID IS NOT NULL
--					then 1 else 0 end

--Print 'LocVar ' +  cast(@LocVar as varchar(1))

-- Return PPPFA with Status Level

DECLARE @BEELevels BIT = IIF ((@InputSupplierBBBEELevel IS NOT NULL AND @InputSupplierBBBEELevel != '' AND @InputSupplierBBBEELevel != '0,0'),1,0) -- Abram Mmako -Story number: 7618
print 'bee ' + cast(@BEELevels as varchar(1))

--IF ((@InputEntTypeEME = 0 AND @InputEntTypeQSE = 0) AND @InputSupplierBBBEELevel IS NOT NULL AND @InputSupplierBBBEELevel != '' AND @InputSupplierBBBEELevel != '0,0')
--BEGIN
--        PRINT 'returning: pppfa with status level'
--        SELECT
--                    TOP (@LocalMaxResults)
--                    r.MasterSupplierIdentificationID
--                    ,r.SupplierNumber
--                    ,r.LegalName
--                    ,r.TradingName
--                    ,r.[Name]
--                    ,r.[Surname]
--                    ,r.[EmailAddress]
--                    ,r.[CellphoneNumber]
--                    ,CAST(0 AS BIT) RestrictedSupplier
--                    ,r.LocalAddress
--                    ,r.RegistrationCode
--                    ,ISNULL(r.TaxStatus, 0) TaxStatus
--                    ,r.Restricted
--                    ,r.Active
--                    ,r.InBusiness
--        FROM
--                #TotalSearchResult r
--                INNER JOIN #BBBEEStatusLevels b ON b.MasterSupplierIdentificationID=r.MasterSupplierIdentificationID
--        WHERE 
--                (@Localtax = 'false' OR r.taxstatus=@Localtax) AND
--                (@LocalAddress = 'false' OR r.LocalAddress=@LocalAddress) AND
--                (@LocalRestricted = 'true' OR r.Restricted =@LocalRestricted) AND
--                -- by default it's set to true and only return suppliers with Active='true
--                (@LocalActive = 'false' OR r.Active =@LocalActive) AND
--                -- by default true, only return suppliers with status 0 (default if not CIPC company), or 4 (CIPC=InBusiness)  
--                (@LocalInBusiness = 'false' OR r.InBusiness=0 OR r.InBusiness=4)
--        GROUP BY
--                r.MasterSupplierIdentificationID
--                ,SupplierNumber
--                ,LegalName
--                ,TradingName
--                ,[Name]
--                ,[Surname]
--                ,[EmailAddress]
--                ,[CellphoneNumber]
--                ,taxstatus
--                ,LocalAddress
--                ,RegistrationCode
--                ,Restricted
--                ,Active
--                ,InBusiness
--        ORDER BY
--                --Relevance desc
--                --CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '0' THEN NEWID() 
--                --END ASC
--                CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '1' THEN r.SupplierNumber
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '2' THEN r.LegalName
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '3' THEN r.TradingName
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '4' THEN r.Name
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '5' THEN r.Surname
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '6' THEN r.EmailAddress
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '7' THEN r.CellphoneNumber
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '9' THEN r.Taxstatus
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '10' THEN r.LocalAddress
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '0' THEN r.MasterSupplierIdentificationID
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '1' THEN r.SupplierNumber
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '2' THEN r.LegalName
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '3' THEN r.TradingName
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '4' THEN r.Name
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '5' THEN r.Surname
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '6' THEN r.EmailAddress
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '7' THEN r.CellphoneNumber
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '9' THEN r.taxstatus
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '10' THEN r.LocalAddress
--                END DESC
--END
--ELSE

DECLARE @PFADemo BIT = IIF (((@InputEntTypeEME = 1 OR @InputEntTypeQSE = 1 OR @InputEntTypeGE = 1 OR @UsePPPFAFilters = 1)),1,0) -- Abram Mmako -Story number: 7618
print 'pfa ' + cast(@PFADemo as varchar(1))

---- Return PPPFA with Enterprise Type
--IF ((@InputEntTypeEME = 1 OR @InputEntTypeQSE = 1) AND (@InputSupplierBBBEELevel IS NULL OR @InputSupplierBBBEELevel = '' OR @InputSupplierBBBEELevel = '0,0'))
--BEGIN
--        PRINT 'returning: pppfa with enterprise type'
--        SELECT
--                    TOP (@LocalMaxResults)
--                    r.MasterSupplierIdentificationID
--                    ,r.SupplierNumber
--                    ,r.LegalName
--                    ,r.TradingName
--                    ,r.[Name]
--                    ,r.[Surname]
--                    ,r.[EmailAddress]
--                    ,r.[CellphoneNumber]
--                    ,CAST(0 AS BIT) RestrictedSupplier
--                    ,r.LocalAddress
--                    ,r.RegistrationCode
--                    ,ISNULL(r.TaxStatus, 0) TaxStatus
--                    ,r.Restricted
--                    ,r.Active
--                    ,r.InBusiness
--        FROM
--                #TotalSearchResult r
--                INNER JOIN #PPPFADemographics b ON b.MasterSupplierIdentificationID=r.MasterSupplierIdentificationID
--        WHERE 
--                (@Localtax = 'false' OR r.taxstatus=@Localtax) AND
--                (@LocalAddress = 'false' OR r.LocalAddress=@LocalAddress) AND
--                (@LocalRestricted = 'true' OR r.Restricted =@LocalRestricted) AND
--                -- by default it's set to true and only return suppliers with Active='true
--                (@LocalActive = 'false' OR r.Active =@LocalActive) AND
--                -- by default true, only return suppliers with status 0 (default if not CIPC company), or 4 (CIPC=InBusiness)  
--                (@LocalInBusiness = 'false' OR r.InBusiness=0 OR r.InBusiness=4)
--        GROUP BY
--                r.MasterSupplierIdentificationID
--                ,SupplierNumber
--                ,LegalName
--                ,TradingName
--                ,[Name]
--                ,[Surname]
--                ,[EmailAddress]
--                ,[CellphoneNumber]
--                ,taxstatus
--                ,LocalAddress
--                ,RegistrationCode
--                ,Restricted
--                ,Active
--                ,InBusiness
--        ORDER BY
--                --Relevance desc
--                --CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '0' THEN NEWID() 
--                --END ASC
--                CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '1' THEN r.SupplierNumber
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '2' THEN r.LegalName
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '3' THEN r.TradingName
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '4' THEN r.Name
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '5' THEN r.Surname
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '6' THEN r.EmailAddress
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '7' THEN r.CellphoneNumber
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '9' THEN r.Taxstatus
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '10' THEN r.LocalAddress
--                END ASC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '0' THEN r.MasterSupplierIdentificationID
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '1' THEN r.SupplierNumber
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '2' THEN r.LegalName
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '3' THEN r.TradingName
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '4' THEN r.Name
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '5' THEN r.Surname
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '6' THEN r.EmailAddress
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '7' THEN r.CellphoneNumber
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '9' THEN r.taxstatus
--                END DESC
--                ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '10' THEN r.LocalAddress
--                END DESC
--END
--ELSE
-- Return Unfiltered Results
--BEGIN 
        PRINT 'returning: unfiltered results 2410'
		--select count(*) from #CommoditySearchResult
		--select count(*) from #LocalitySearchResult;
		--print 'lp ' + @InputLocationSearchPhrase;
		--print 'sid ' + isnull(@InputSuburbID,'null');
		--print 'Cid ' + isnull(@InputSuburbID,'null');
		--print 'Mid ' + isnull(@InputSuburbID,'null');
		--print 'Did ' + isnull(@InputSuburbID,'null');
		--print 'Pid ' + isnull(@InputSuburbID,'null');

		--These variables are set before the query BECAUSE the OR in a WHERE clause messes with the execution plan and results in slow response
		DECLARE @LocationSearchAllEmpty bit = 0
		DECLARE @CommoditySearchAllEmpty bit = 0

		DECLARE @CommoditySearchNotEmpty bit = 0
		DECLARE @LocationSearchNotEmpty bit = 0

		IF (
				(LTRIM(RTRIM(@InputLocationSearchPhrase)) = '' OR @InputLocationSearchPhrase IS NULL)
				AND (@InputSuburbID = '' OR @InputSuburbID IS NULL)
				AND (@InputCityID = '' OR @InputCityID IS NULL)
				AND (@InputMunicipalityID = '' OR @InputMunicipalityID IS NULL)
				AND (@InputDistrictID = '' OR @InputDistrictID IS NULL)
				AND (@InputProvinceID = '' OR @InputProvinceID IS NULL)
			)
		SELECT @LocationSearchAllEmpty = 1 

		IF (
				(LTRIM(RTRIM(@InputCommoditySearchPhrase)) = '' OR @InputCommoditySearchPhrase IS NULL)
				AND (@InputCommodityID = '' OR @InputCommodityID IS NULL)
				AND (@InputClassID = '' OR @InputClassID IS NULL)
				AND (@InputFamilyID = '' OR @InputFamilyID IS NULL)
				AND (@InputSegmentID = '' OR @InputSegmentID IS NULL)
			)
		SELECT @CommoditySearchAllEmpty = 1 

		IF
			(LTRIM(RTRIM(@InputCommoditySearchPhrase)) != ''
			OR @InputCommoditySearchPhrase IS NOT NULL 
			OR @InputCommodityID != ''
			OR @InputCommodityID IS NOT NULL
			OR @InputClassID != ''
			OR @InputClassID IS NOT NULL
			OR @InputFamilyID != ''
			OR @InputFamilyID IS NOT NULL
			OR @InputSegmentID != ''
			OR @InputSegmentID IS NOT NULL)
		SELECT @CommoditySearchNotEmpty = 1
		
		IF
			(
				LTRIM(RTRIM(@InputLocationSearchPhrase)) != ''
				OR @InputLocationSearchPhrase IS NOT NULL 
				OR @InputSuburbID != ''
				OR @InputSuburbID IS NOT NULL
				OR @InputCityID != ''
				OR @InputCityID IS NOT NULL
				OR @InputMunicipalityID != ''
				OR @InputMunicipalityID IS NOT NULL
				OR @InputDistrictID != ''
				OR @InputDistrictID IS NOT NULL
				OR @InputProvinceID != ''
				OR @InputProvinceID IS NOT NULL
			)
		SELECT @LocationSearchNotEmpty = 1 


		IF OBJECT_ID('tempdb..#TempSearchResults') IS NOT NULL
		    DROP TABLE #TempSearchResults;

		CREATE TABLE #TempSearchResults(
			[UserID] [int] NOT NULL,
			[RowNumber] [bigint] NOT NULL,
			[SearchDateTime] [datetime] NOT NULL,
			[MasterSupplierIdentificationID] [int] NOT NULL,
			[SupplierNumber] [varchar](20) NOT NULL,
			[LegalName] [varchar](500) NULL,
			[TradingName] [varchar](500) NULL,
			[Name] [varchar](150) NULL,
			[Surname] [varchar](150) NULL,
			[EmailAddress] [varchar](150) NULL,
			[CellphoneNumber] [varchar](30) NULL,
			[RestrictedSupplier] [bit] NULL,
			[LocalAddress] [bit] NULL,
			[RegistrationCode] [uniqueidentifier] NULL,
			[TaxStatus] [bit] NULL,
			[Restricted] [bit] NULL,
			[Active] [bit] NULL,
			[InBusiness] [int] NULL,
			[AddToReport] [bit] NOT NULL DEFAULT ((0)),
			[LocalPreferredAddress] [bit] NULL
		)

		;WITH Address_CTE (LocalAddress,LocalPreferredAddress, MSID)  
		AS  
		-- Define the CTE query.  
		(  
				Select 1 LocalAddress, ma.IsPreferred as LocalPreferredAddress, lma.MasterSupplierID from CONTAINSTABLE([vFTSMDLocalityXML], ( [FullLocalityName] ), @LocalLocationSearchPhrase) AS KEY_TBL
				INNER JOIN [vFTSMDLocalityXML] AS FT_TBL ON FT_TBL.WardID = KEY_TBL.[KEY] 
				inner join MasterAddress ma on ma.SuburbID=FT_TBL.SuburbID  and ma.IsActive = 1
				inner join LinkMasterSupplierAddress lma on lma.MasterAddressID=ma.MasterAddressID
				where @InputLocationSearchPhrase !=''
				AND (@InputSupplierLocalPreferredAddress = 0 OR (@InputSupplierLocalPreferredAddress = 1 and ma.IsPreferred = 1))

				union
						
				Select 1 LocalAddress,ma.IsPreferred as LocalPreferredAddress, lmsa.MasterSupplierID from MasterAddress ma
                inner join LinkMasterSupplierAddress lmsa on lmsa.MasterAddressID=ma.MasterAddressID
                --inner join #TotalSearchResult tsr on tsr.MasterSupplierIdentificationID=lmsa.MasterSupplierID
				WHERE
                CountryID=249 --only check local addresses
                AND  ma.IsActive = 1
                AND (@InputSupplierLocalPreferredAddress = 0 OR (@InputSupplierLocalPreferredAddress = 1 and ma.IsPreferred = 1))
                and 
                (
                ( ( ( @InputDistrictID != '' OR @InputDistrictID IS NOT NULL ) AND ( ma.[DistrictID] IN ( SELECT IDs FROM @DistrictIDs ) ) ) ) 
                or ( ( ( @InputProvinceID != '' OR @InputProvinceID IS NOT NULL ) AND ( ma.[ProvinceID] IN ( SELECT IDs FROM @ProvinceIDs ) ) )) 
                or ( ( ( @InputMunicipalityID != '' OR @InputMunicipalityID IS NOT NULL ) AND ( ma.[MunicipalityID] IN ( SELECT IDs FROM  @MunicipalityIDs ) ) )  ) 
                or ( ( ( @InputCityID != '' OR @InputCityID IS NOT NULL ) AND ( ma.[CityID] IN ( SELECT IDs FROM @CityIDs ) ) ) ) 
                or ( ( ( @InputSuburbID != '' OR @InputSuburbID IS NOT NULL ) AND ( ma.[SuburbID] IN ( SELECT IDs FROM @SuburbIDs ) ) ) ) 
                )
		)

		INSERT INTO #TempSearchResults 
					(
						UserID
						,RowNumber
						,SearchDateTime
						,MasterSupplierIdentificationID
						,SupplierNumber
						,LegalName
						,TradingName
						,Name
						,Surname
						,EmailAddress
						,CellphoneNumber
						,RestrictedSupplier
						,LocalAddress
						,LocalPreferredAddress
						,RegistrationCode
						,TaxStatus
						,Restricted
						,Active
						,InBusiness
					)
		
        SELECT TOP (@LocalMaxResults)
                    @LocalUserID UserID
					,ROW_NUMBER() OVER(ORDER BY NEWID()) AS RowNumber -- this way the rowno is generated as data is inserted and not by any col
					, getdate() SearchDateTime
					,msi.MasterSupplierIdentificationID
                    ,msi.SupplierNumber
                    ,msd.LegalName
                    ,msd.TradingName
                    ,Contact.[Name]
                    ,Contact.[Surname]
                    ,Contact.[EmailAddress]
                    ,Contact.[CellphoneNumber]
					,cast(ISNULL(Restricted.Value,0) as bit) RestrictedSupplier
                    ,cast(isnull(ACTE.LocalAddress,0) as bit) LocalAddress
                    ,cast(isnull(ACTE.LocalPreferredAddress,0) as bit) LocalPreferredAddress
                    ,cast(msi.SupplierRegistrationSecurityNumber as varchar(50)) RegistrationCode
					,cast(Tax.IsValidCertificate as bit) TaxStatus
                    ,cast(Restricted.Value as bit) Restricted
                    ,cast(msi.IsActive as bit) Active
					,msd.BusinessStatusID InBusiness
					
					--,isnull(BankAccount.BankAccountVerified,0)
        FROM
                (
						(
							--Commodities only
							--print 'comm only'
							SELECT DISTINCT 
								msi.MasterSupplierIdentificationID
								,mc.MasterCommodityID
							FROM
								#CommoditySearchResult csr
								INNER JOIN MasterCommodityGroupItem mcgi on csr.CommodityID=mcgi.CommodityID
								INNER JOIN MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupID
								INNER JOIN MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
								INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=mc.MasterCommodityID
								INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=lmsc.MasterSupplierIdentificationID
									AND msi.SupplierStateID=1
								--INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
							WHERE
								mc.IsActive = 1 
								--@LocVar=0
								and 
								(
									@CommoditySearchNotEmpty = 1
								) 
								and
								(
									@LocationSearchAllEmpty = 1
								)
						)

						UNION

						(
							--Locations only
							SELECT DISTINCT 
								msi.MasterSupplierIdentificationID
								,lmsc.MasterCommodityID
							FROM
									#LocalitySearchResult lsr --[#LocationSearchResult] lsr
									inner join MasterCommodity mc on mc.MasterCommodityID=lsr.SupplierCommGroupID
                                    INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=lsr.SupplierCommGroupID
									INNER JOIN [dbo].[MasterSupplierDetail] msd ON msd.[MasterSupplierIdentificationID] = lmsc.[MasterSupplierIdentificationID]
                                    INNER JOIN MasterSupplierIdentification msi on msd.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
										AND msi.SupplierStateID=1
                                    --INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
							WHERE
								mc.IsActive = 1 
								and 
								(
									@LocationSearchNotEmpty = 1
								)
								and
								(
									@CommoditySearchAllEmpty = 1
								)
						)

						UNION

						(
							--Comm and Loc
							SELECT DISTINCT 
								msi.MasterSupplierIdentificationID
								,lmsc.MasterCommodityID
							FROM
                                #CommoditySearchResult csr
                                INNER JOIN MasterCommodityGroupItem mcgi on csr.CommodityID=mcgi.CommodityID
                                INNER JOIN MasterCommodityGroup mcg on mcg.MasterCommodityGroupID=mcgi.MasterCommodityGroupID
                                INNER JOIN MasterCommodity mc on mc.MasterCommodityID=mcg.MasterCommodityID
                                INNER JOIN LinkMasterSupplierCommodity lmsc on lmsc.MasterCommodityID=mc.MasterCommodityID
                                INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=lmsc.MasterSupplierIdentificationID
									AND msi.SupplierStateID=1
                                --INNER JOIN MDSupplierState SS  WITH(NOLOCK) ON SS.SupplierStateID = msi.SupplierStateID AND SS.EventCode <> 'STATE_DELETED'
                                INNER JOIN #LocalitySearchResult lsr on lsr.SupplierCommGroupID=mc.MasterCommodityID
                            WHERE
                                mc.IsActive = 1
								and
								(
									@CommoditySearchNotEmpty = 1
								) 
								and
								(
									@LocationSearchNotEmpty = 1
								)
						)
				)
				r
				inner join MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID=r.MasterSupplierIdentificationID
				inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID= msi.MasterSupplierIdentificationID
				LEFT JOIN SupplierSearchTracking t on t.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
				left JOIN #BBBEEStatusLevels b on b.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
				left JOIN #PPPFADemographics d ON d.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
				left join Address_CTE ACTE on ACTE.MSID=msi.MasterSupplierIdentificationID
		
				outer apply
					(select top 1 mt.IsValidCertificate from LinkMasterSupplierTax lmst
											inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
											where lmst.MasterSupplierID=r.MasterSupplierIdentificationID
											order by mt.LastValidationDate desc
					)Tax
				outer apply
				(
					Select top 1 msf.Value from LinkMasterSupplierSupplierFlag lmsf 
                    inner join MasterSupplierFlag msf on msf.MasterSupplierFlagID=lmsf.MasterSupplierFlagID
                    where msf.SupplierFlagTypeID = 2 and msf.Value = 'true'
						and lmsf.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID 
				)Restricted
				outer apply
				(
					    Select top 1 mc.Name, mc.Surname, mc.EmailAddress, mc.CellphoneNumber from [LinkMasterSupplierContact] lmsc 
						INNER JOIN [dbo].[MasterContact] mc ON mc.[MasterContactID] = lmsc.[MasterContactID]
						where lmsc.[MasterSupplierID] = msi.[MasterSupplierIdentificationID] and mc.IsPreferred=1
						--order by mc.IsPreferred desc
				)Contact
				OUTER APPLY
				(
					Select 1 BankAccountVerified from LinkMasterBankAccount lmb 
                    INNER JOIN MasterBankAccount ba WITH(NOLOCK) ON lmb.MasterBankAccountID = ba.MasterBankAccountID
                    INNER JOIN MDBankVerificationStatus vs WITH(NOLOCK) ON ba.BankVerificationStatusID = vs.BankVerificationStatusID
					WHERE
						msi.MasterSupplierIdentificationID = lmb.MasterSupplierIdentificationID
						and vs.EventCode = 'STATUS_VERIFIED' 
						and vs.IsActive = 1 
				)BankAccount
				OUTER APPLY
				(
					select distinct msi1.MasterSupplierIdentificationID, 1 HasAccreditation
					from MasterSupplierIdentification msi1
					inner join LinkMasterSupplierAccreditation la on la.MasterSupplierIdentificationID=msi1.MasterSupplierIdentificationID
					inner join MasterAccreditation ma on ma.MasterAccreditationID=la.MasterAccreditationID
					inner join @AccreditationBodyIDs a on a.IDs=ma.AccreditationBodyID
					where msi1.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID --in (61,92,94,93)
						AND ma.StatusID=1 -- filter out all inactive accreditations
						AND ma.ExpiryDate >= getdate()
						AND 
						(
							@LocalAccreditationClassGrade='false'
							OR
							@NoAccreditationClassGrade = 
							(
								SELECT count(a1.IDs) FROM LinkMasterSupplierAccreditation la1
								INNER JOIN MasterAccreditation ma1 ON la1.MasterAccreditationID=ma1.MasterAccreditationID
								INNER JOIN LinkMasterSupplierAccreditationGrade lag on lag.MasterSupplierAccreditationID=ma1.MasterAccreditationID
								INNER JOIN MDAccreditationGrade mag on mag.AccreditationGradeID=lag.AccreditationGradeID
								INNER JOIN LinkMasterSupplierAccreditationClass lac on lac.LinkMasterSupplierAccreditationGradeID=lag.LinkMasterSupplierAccreditationGradeID
								INNER JOIN MDAccreditationClass mac on mac.AccreditationClassID=lac.AccreditationClassID								
								INNER JOIN @AccreditationClassGradeIDs a1 on a1.IDs=(mag.Code + ':' + mac.Code)
								INNER JOIN MasterCIDBGradingInformation mc on mc.MasterAccreditationID=ma.MasterAccreditationID
								WHERE la1.MasterSupplierIdentificationID=msi.MasterSupplierIdentificationID
								AND (@LocalAccreditationPotentiallyEmerging='false' OR @LocalAccreditationPotentiallyEmerging=mc.IsPotentiallyEmerging)
							)
							--(mg.Code + ':' + ml.Code IN (SELECT IDs FROM @AccreditationClassGradeIDs))
						)
					GROUP BY msi1.MasterSupplierIdentificationID
					--Checking here that the no of accred bodies that did inner join is same amount as incoming params to make sure ALL joined
					HAVING count(distinct ma.AccreditationBodyID)>=@NoAccreditationBodies
				)AccreditationAND
				OUTER APPLY
				(
					SELECT 1 HasAccreditation FROM LinkMasterSupplierAccreditation la
					INNER JOIN MasterAccreditation ma ON la.MasterAccreditationID=ma.MasterAccreditationID
					LEFT JOIN LinkMasterSupplierAccreditationGrade gr on gr.MasterSupplierAccreditationID=ma.MasterAccreditationID
					LEFT JOIN MDAccreditationGrade mg on mg.AccreditationGradeID=gr.AccreditationGradeID
					LEFT JOIN LinkMasterSupplierAccreditationClass cl on cl.LinkMasterSupplierAccreditationGradeID=gr.LinkMasterSupplierAccreditationGradeID
					LEFT JOIN MDAccreditationClass ml on ml.AccreditationClassID=cl.AccreditationClassID
					LEFT JOIN MasterCIDBGradingInformation mc on mc.MasterAccreditationID=ma.MasterAccreditationID
					WHERE
						msi.MasterSupplierIdentificationID = la.MasterSupplierIdentificationID
						AND ma.StatusID=1 -- filter out all inactive accreditations
						AND ma.ExpiryDate >= getdate()
						AND (@LocalAccreditationPotentiallyEmerging='false' OR @LocalAccreditationPotentiallyEmerging=mc.IsPotentiallyEmerging)
						AND ma.AccreditationBodyID IN (SELECT IDs FROM @AccreditationBodyIDs)
						AND 
						(
							@LocalAccreditationClassGrade='false'
							OR
							(mg.Code + ':' + ml.Code IN (SELECT IDs FROM @AccreditationClassGradeIDs))
						)
				)AccreditationOR
        WHERE 
                (
					--This is to include or exclude the BEE join				
					((@BEELevels=1 AND b.MasterSupplierIdentificationID is not null) 
					OR
					(@BEELevels=0 OR @BEELevels is null))
					
				) AND
                (
					--This is to include or exclude the Demographics join				
					((@PFADemo=1 AND d.MasterSupplierIdentificationID is not null) 
					OR
					(@PFADemo=0 OR @PFADemo is null))
					
				) AND
				(
					(
						(@LocalAccreditationOperator='AND' AND (@LocalAccreditation = 'false' OR ISNULL(AccreditationAND.HasAccreditation,0) = @LocalAccreditation))
						OR 
						(@LocalAccreditationOperator='OR' AND (@LocalAccreditation = 'false' OR ISNULL(AccreditationOR.HasAccreditation,0) = @LocalAccreditation))
					) OR @LocalAccreditationOperator IS NULL
				) AND

				(@Localtax = 'false' OR Tax.IsValidCertificate=@Localtax) AND
                (@LocalAddress = 'false' OR ACTE.LocalAddress=@LocalAddress) AND
                (@LocalPreferredAddress = 'false' OR ACTE.LocalPreferredAddress=@LocalPreferredAddress) AND
                (@LocalRestricted = 'true' OR ISNULL(Restricted.Value,0) =@LocalRestricted) AND
    --            -- by default it's set to true and only return suppliers with Active='true
                (@LocalActive = 'false' OR msi.IsActive =@LocalActive) AND
    --            -- by default true, only return suppliers with status 0 (default if not CIPC company), or 4 (CIPC=InBusiness)    or 26	(CIPC=Business Rescue)
                (@LocalInBusiness = 'false' OR msd.BusinessStatusID=0 OR msd.BusinessStatusID=4 OR msd.BusinessStatusID=26) AND 
				(@InputHasValidBank = 'false' OR BankAccount.BankAccountVerified=@InputHasValidBank) AND
				(@LocalSupplierName = '' or @LocalSupplierName is null
						OR msi.SupplierNumber=@LocalSupplierName
						OR msd.LegalName LIKE '%' + @LocalSupplierName + '%'
						OR msd.TradingName LIKE '%' + @LocalSupplierName + '%')
				
				AND --Exclude suppliers that have any government employee .Only consider suppliers who do not have government ownership
				( 
					msd.SupplierClassificationID = 6 --Government Entity					
					OR msd.SupplierClassificationID = 5 --State Owned Entity				
					OR ( msd.SupplierClassificationID = 4 AND msd.SupplierSubClassificationID = 15) -- CIPC Company and State Owned Company
					OR (select top 1 1 
						FROM [LinkMasterSupplierOwnership] E WITH(NOLOCK)
						INNER JOIN [dbo].[MasterOwnership] A WITH (NOLOCK) ON A.[MasterOwnershipID] = E.[MasterOwnershipID]
						WHERE 1 = (SELECT TOP 1 CASE WHEN MSF.Value IS NULL THEN 0 ELSE MSF.Value END 
										FROM [dbo].[MasterSupplierFlag] MSF WITH(NOLOCK)
										INNER JOIN [dbo].[MDSupplierFlag] MDF WITH(NOLOCK) ON MSF.SupplierFlagTypeID = MDF.SupplierFlagID AND MSF.SubsetID = 6 AND MSF.SupplierFlagTypeID = 1
										Where MSF.MasterSubsetID = A.MasterOwnershipID)
						and E.[MasterSupplierID]  = msi.MasterSupplierIdentificationID
					 ) is null 
				)


				AND  --RFQ Filters
				(
					(
						@ExcludeSuppliersInvited = 0 
							OR ( 
									@ExcludeSuppliersInvited = 1 
									and 
									msi.MasterSupplierIdentificationID not in (
										select top 1 l.MasterSupplierIdentificationID 
										from LinkSupplierRFQ l WITH (NOLOCK) 
										where l.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
										--BEGIN OOS FILTER
										--If OoS filter is seletected the filter invitation based on it
											AND 
											(
												@ExcludeSuppliersInvitedByThisOoSID = 0 --No OOS selected
												OR 
												@ExcludeSuppliersInvitedByThisOoSID = -1 --Any OOS 
												OR 
												@ExcludeSuppliersInvitedByThisOoSID = ( select top 1 r.OOSPublisherID from rfq r WHERE r.RFQID = l.RFQID )
											)
										--END OOS FILTER
										--BEGIN period FILTER
										--If the period filter is seletected the filter invitation based on it
											AND 
											(
												@ExcludeSuppliersSelectedPeriod is null --Period not selected
												OR 
												( 
													(@ExcludeSuppliersSelectedPeriod = '3 months' AND  l.CreatedDate >= dateadd(month, -3, getdate()))
													OR 
													(@ExcludeSuppliersSelectedPeriod = '6 months' AND  l.CreatedDate >= dateadd(month, -6, getdate()))
													OR 
													(@ExcludeSuppliersSelectedPeriod = '9 months' AND  l.CreatedDate >= dateadd(month, -9, getdate()))
													OR 
													(@ExcludeSuppliersSelectedPeriod = '12 months' AND  l.CreatedDate >= dateadd(month, -12, getdate()))
												)
											)
										--END BEGIN period FILTER											
									)
								)
					)
					AND
					(
						@ExcludeSuppliersAwarded = 0 
							OR ( 
									@ExcludeSuppliersAwarded = 1 
									and 
									msi.MasterSupplierIdentificationID not in (
										select top 1 l.MasterSupplierIdentificationID 
										from LinkSupplierRFQ l WITH (NOLOCK) 
										where l.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
										      AND l.Awarded = 1

										--BEGIN OOS FILTER
										--If OoS filter is seletected the filter invitation based on it
											AND 
											(
												@ExcludeSuppliersInvitedByThisOoSID = 0 --No OOS selected
												OR 
												@ExcludeSuppliersInvitedByThisOoSID = -1 --Any OOS 
												OR 
												@ExcludeSuppliersInvitedByThisOoSID = ( select top 1 r.OOSPublisherID from rfq r WHERE r.RFQID = l.RFQID )
											)
										--END OOS FILTER
										--BEGIN period FILTER
										--If the period filter is seletected the filter invitation based on it
											AND 
											(
												@ExcludeSuppliersSelectedPeriod is null --Period not selected
												OR 
												( 
													(@ExcludeSuppliersSelectedPeriod = '3 months' AND  l.CreatedDate >= dateadd(month, -3, getdate()))
													OR 
													(@ExcludeSuppliersSelectedPeriod = '6 months' AND  l.CreatedDate >= dateadd(month, -6, getdate()))
													OR 
													(@ExcludeSuppliersSelectedPeriod = '9 months' AND  l.CreatedDate >= dateadd(month, -9, getdate()))
													OR 
													(@ExcludeSuppliersSelectedPeriod = '12 months' AND  l.CreatedDate >= dateadd(month, -12, getdate()))
												)
											)
										--END BEGIN period FILTER										      
									)
								)
					)
					AND
					(
						@ExcludeSuppliersIssuedAPurchaseOrder = 0 
							OR ( 
									@ExcludeSuppliersIssuedAPurchaseOrder = 1 
									and 
									msi.MasterSupplierIdentificationID not in (
										select top 1 l.MasterSupplierIdentificationID 
										from MasterSupplierOrders l WITH (NOLOCK) 
										where l.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID 

										--BEGIN OOS FILTER
										--If OoS filter is seletected the filter invitation based on it
											AND 
											(
												@ExcludeSuppliersInvitedByThisOoSID = 0 --No OOS selected
												OR 
												@ExcludeSuppliersInvitedByThisOoSID = -1 --Any OOS 
												OR 
												@ExcludeSuppliersInvitedByThisOoSID = l.GovernmentTypeID 
											)
										--END OOS FILTER
										--BEGIN period FILTER
										--If the period filter is seletected the filter invitation based on it
											AND 
											(
												@ExcludeSuppliersSelectedPeriod is null --Period not selected
												OR 
												( 
													(@ExcludeSuppliersSelectedPeriod = '3 months' AND  l.OrderDate >= dateadd(month, -3, getdate()))
													OR 
													(@ExcludeSuppliersSelectedPeriod = '6 months' AND  l.OrderDate >= dateadd(month, -6, getdate()))
													OR 
													(@ExcludeSuppliersSelectedPeriod = '9 months' AND  l.OrderDate >= dateadd(month, -9, getdate()))
													OR 
													(@ExcludeSuppliersSelectedPeriod = '12 months' AND  l.OrderDate >= dateadd(month, -12, getdate()))
												)
											)
										--END BEGIN period FILTER										
									)
								)
					)
				)

        GROUP BY
                msi.MasterSupplierIdentificationID
                ,msi.SupplierNumber
                ,msd.LegalName
                ,msd.TradingName
                ,Contact.[Name]
                ,Contact.[Surname]
                ,Contact.[EmailAddress]
                ,Contact.[CellphoneNumber]
                ,Tax.IsValidCertificate
                ,ACTE.LocalAddress
                ,ACTE.LocalPreferredAddress
                ,msi.SupplierRegistrationSecurityNumber
                ,Restricted.Value
                ,msi.IsActive
                ,msd.BusinessStatusID
				,BankAccount.BankAccountVerified
				,t.SearchCount
		ORDER BY  t.SearchCount,RowNumber
        --ORDER BY 
        --        --Relevance desc
        --        CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '0' THEN NEWID() 
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '1' THEN msi.SupplierNumber
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '2' THEN msd.LegalName
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '3' THEN msd.TradingName
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '4' THEN Contact.Name
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '5' THEN Contact.Surname
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '6' THEN Contact.EmailAddress
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '7' THEN Contact.CellphoneNumber
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '9' THEN Tax.IsValidCertificate
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'TRUE' AND @LocalSortField = '10' THEN ACTE.LocalAddress
        --        END ASC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '0' THEN msi.MasterSupplierIdentificationID
        --        END DESC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '1' THEN msi.SupplierNumber
        --        END DESC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '2' THEN msd.LegalName
        --        END DESC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '3' THEN msd.TradingName
        --        END DESC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '4' THEN Contact.Name
        --        END DESC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '5' THEN Contact.Surname
        --        END DESC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '6' THEN Contact.EmailAddress
        --        END DESC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '7' THEN Contact.CellphoneNumber
        --        END DESC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '9' THEN Tax.IsValidCertificate
        --        END DESC
        --        ,CASE WHEN @LocalSortOrder = 'FALSE' AND @LocalSortField = '10' THEN ACTE.LocalAddress
        --        END DESC
				

				--Remove duplicates
				DELETE t1 
				FROM #TempSearchResults t1 
				INNER JOIN #TempSearchResults t2 ON t2.MasterSupplierIdentificationID = t1.MasterSupplierIdentificationID
				WHERE t1.RowNumber > t2.RowNumber AND t1.MasterSupplierIdentificationID = t2.MasterSupplierIdentificationID 

				--COpy the results from temp table to the final table
				INSERT INTO SearchResults (UserID
					,RowNumber
					,SearchDateTime,MasterSupplierIdentificationID,SupplierNumber,LegalName,TradingName,Name,Surname,EmailAddress,CellphoneNumber,RestrictedSupplier,LocalAddress,LocalPreferredAddress,RegistrationCode,TaxStatus,Restricted,Active,InBusiness) 
				SELECT  UserID
					, row_number() over(order by NEWID()) AS RowNumber
					,SearchDateTime,MasterSupplierIdentificationID,SupplierNumber,LegalName,TradingName,Name,Surname,EmailAddress,CellphoneNumber,RestrictedSupplier,LocalAddress,LocalPreferredAddress,RegistrationCode,TaxStatus,Restricted,Active,InBusiness
				FROM #TempSearchResults
  				

 				-- UPDATE search counter for supplier appearing for the first time in the search
				UPDATE SupplierSearchTracking
				SET SearchCount = SearchCount+1, EditDate = GETDATE(), EditUserID = @LocalUserID
				WHERE MasterSupplierIdentificationID in  ( select r.MasterSupplierIdentificationID  from #TempSearchResults r WHERE r.UserID = @LocalUserID)

				-- INSERT search counter for supplier appearing for the first time in the search
				INSERT INTO SupplierSearchTracking ( MasterSupplierIdentificationID,SupplierNumber, SearchCount,EditDate,CreatedDate,EditUserID,CreatedUserID )
				SELECT  r.MasterSupplierIdentificationID, r.SupplierNumber, 1, GETDATE(), GETDATE(), @LocalUserID,@LocalUserID
				FROM    #TempSearchResults r 
				where  r.UserID = @LocalUserID
				 AND r.MasterSupplierIdentificationID not in ( select t.MasterSupplierIdentificationID from SupplierSearchTracking t )


				--Get the results
			SELECT --UserID
					RowNumber
					--,SearchDateTime
					,SearchResults.MasterSupplierIdentificationID
					,SearchResults.SupplierNumber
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
					  FOR XML PATH('')), 1, 1, '') )as SupplierAccreditations 
					,
					
					(select top 1 c.Name  from LinkMasterSupplierBBBEEDetails l 
					INNER JOIN MasterBBBEEDetails d on l.MasterBBBEEDetailsID = d.MasterBBBEEDetailsID
					INNER JOIN MDBBBEEStatusLevelOfContributor c on c.BBBEEStatusLevelOfContributorID = d.BBBEEStatusLevelOfContributorID
					where l.MasterSupplierIdentificationID = SearchResults.MasterSupplierIdentificationID)	  as BBBEELevelOfContribution ,
					(select top 1 cast(mt.IsValidCertificate as bit) 
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = SearchResults.SupplierNumber
		order by mt.LastValidationDate desc) as TaxStatus,
		cast((CASE WHEN (SELECT count(*)  FROM vSupplierDirectorFlag vGovEmp
								INNER JOIN [MasterOwnership] mo on mo.MasterOwnershipID = vGovEmp.MasterOwnershipID 
								AND NOT (vGovEmp.SupplierClassificationID = 4 AND vGovEmp.SupplierSubClassificationID = 15)
								AND vGovEmp.SupplierClassificationID NOT IN (6,5)
								WHERE SupplierNumber = SearchResults.SupplierNumber) = 0 THEN 0 ELSE 1 END) as bit) as IsGovEmp,
	    --dbo.IsGovEmployee(LS.SupplierNumber) as IsGovEmp,
		cast(dbo.IsRestrictedSupplier(SearchResults.SupplierNumber) as bit) as IsSupplierRestricted,
		cast(dbo.IsTheAnyDirectorRestricted(SearchResults.SupplierNumber) as bit) as IsAnyDirectorRestricted,
	   (select top 1 mt.ValidationResponse
		from LinkMasterSupplierTax lmst
		inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
		inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
		Where msii.SupplierNumber = SearchResults.SupplierNumber
		order by mt.LastValidationDate desc) as TaxValidationResponseMsg,
		(select top 1 msii.SupplierRegistrationSecurityNumber
		FRom MasterSupplierIdentification msii
		Where msii.SupplierNumber = SupplierNumber) as SupplierRegistrationSecurityNumber,
		dbo.CheckDirectPossibleDirectorCollusion(SearchResults.SupplierNumber, @RFQID) as PossibleCollusion,
		(	SELECT top 1 MBD.[MasterBBBEEDetailsID]   
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID =  (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = SearchResults.SupplierNumber))
			AND MBD.CertificateTypeID <> 4 ) as MasterBBBEEDetailsID,
		(	SELECT top 1 MBD.[BBBEEStatusID]   
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = SearchResults.SupplierNumber))
			AND MBD.CertificateTypeID <> 4 	) as BBBEEStatusID,
		(	SELECT MBD.[BBBEEStatusLevelOfContributorID]   
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = (select top 1 MasterSupplierIdentificationID from MasterSupplierIdentification msi where msi.SupplierNumber = SearchResults.SupplierNumber))
			AND MBD.CertificateTypeID <> 4 	) as BBBEEStatusLevelOfContributorID

				FROM SearchResults
				LEFT JOIN SupplierSearchTracking t on t.MasterSupplierIdentificationID = SearchResults.MasterSupplierIdentificationID
				WHERE UserID = @LocalUserID
					and (@LocalPageSize is null OR RowNumber <= @LocalPageSize)
					and SearchResults.SupplierNumber NOT IN (select SupplierNumber From LinkSupplierRFQ where RFQID = @RFQID )
					and (SearchResults.SupplierNumber = @SupplierNumber or @SupplierNumber = '')
				ORDER BY t.SearchCount ,RowNumber

				OPTION(RECOMPILE)
--END           

END -- PROC END

        --Gran report user access to execute the SP
DECLARE @SQL VARCHAR(255);

SET @SQL = 
(SELECT CASE lower(@@servername)
        WHEN 'devcsdsqlv1\sql2012'
                THEN 'GRANT EXECUTE ON [FTSGetSearchResultsInclName] TO [CSD\DevReportReader]'
        WHEN 'testcsdsqlv1\sql2012'
                THEN 'GRANT EXECUTE ON [FTSGetSearchResultsInclName] TO [CSD\TestReportReader]'
        WHEN 'uatcsdsqlv1\sql2012'
                THEN 'GRANT EXECUTE ON [FTSGetSearchResultsInclName] TO [CSD\UATReportReader]'
        WHEN 'prodcsdsqlv1\sql2012'
                THEN 'GRANT EXECUTE ON [FTSGetSearchResultsInclName] TO [CSD\ProdReportReader]'
END)
              
EXEC (@SQL);
GO

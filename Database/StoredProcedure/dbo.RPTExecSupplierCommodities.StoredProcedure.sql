USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTExecSupplierCommodities]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

--IF EXISTS (SELECT 1 FROM sys.objects WHERE [type] = 'P' AND [name] = 'RPTExecSupplierCommodities')
--    DROP PROCEDURE dbo.[RPTExecSupplierCommodities];
--GO
--SET ANSI_NULLS ON
--GO
--SET QUOTED_IDENTIFIER ON
--GO
--IF NOT EXISTS (SELECT 1 FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RPTExecSupplierCommodities]') AND type in (N'P', N'PC'))
--BEGIN
--EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RPTExecSupplierCommodities] AS' 
--END
--GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Commodities Data per supplier
--Usage:		EXEC [dbo].[RPTSupplierCommodities] 'MAAA0000006', 'CFAC82CD-A949-44F5-8C68-E58E0591BB9A'
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTExecSupplierCommodities]
	@SupplierNumber varchar (11),
	@SupplierRegistrationSecurityNumber varchar(36)
AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

		-- Get Supplier Identification ID --
        DECLARE @SupplierIdentificationID INT;
        SELECT
            @SupplierIdentificationID = [MasterSupplierIdentificationID]
        FROM
            [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
        WHERE
            [SupplierNumber] = @SupplierNumber;

		IF OBJECT_ID('tempdb..#CommodityType') IS NOT NULL
			DROP TABLE #CommodityType;
		IF OBJECT_ID('tempdb..#FinalCommodityType') IS NOT NULL
			DROP TABLE #FinalCommodityType;
		IF OBJECT_ID('tempdb..#FinalCommodityType2') IS NOT NULL
			DROP TABLE #FinalCommodityType2;
		IF OBJECT_ID('tempdb..#CommodityTypePvt') IS NOT NULL
			DROP TABLE #CommodityTypePvt;
		IF OBJECT_ID('tempdb..#LLast') IS NOT NULL
			DROP TABLE #LLast;
		IF OBJECT_ID('tempdb..#THEEND') IS NOT NULL
			DROP TABLE #THEEND;
		IF OBJECT_ID('tempdb..#BREAK') IS NOT NULL
			DROP TABLE #BREAK;
		IF OBJECT_ID('tempdb..#THEEN') IS NOT NULL
			DROP TABLE #THEEN

		-- Get Data --
		DECLARE @MasterCommodity TABLE 
		([MasterCommodityID] INT NOT NULL,
		[CommodityFamilyID] INT NOT NULL,
		[Commodity Family] VARCHAR(8000) NOT NULL);

		INSERT INTO @MasterCommodity
		SELECT 
			DISTINCT A.[MasterCommodityID] ,d.CommodityFamilyID,d.Name
		FROM [dbo].[MasterCommodity] A WITH (NOLOCK)
		INNER JOIN [dbo].[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
		INNER JOIN (SELECT
						[MasterSupplierIdentificationID]
					FROM
						[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
					WHERE
						MasterSupplierIdentificationID = @SupplierIdentificationID
						AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
					) msi ON msi.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
				AND a.IsActive = 1
		INNER JOIN   [dbo].MasterCommodityGroup i  WITH (NOLOCK)
			   ON    i.MasterCommodityID= a.MasterCommodityID
		INNER JOIN   [dbo].MasterCommodityGroupItem e  WITH (NOLOCK)
			   ON    e.MasterCommodityGroupID = i.MasterCommodityGroupID
		INNER JOIN   [dbo].[MDCommodityFamily] d  WITH (NOLOCK)
			   ON    d.SegmentID = i.SegmentID
		INNER JOIN   [dbo].[MDCommoditySegment] ds  WITH (NOLOCK)
			   ON    ds.CommoditySegmentID = i.SegmentID
		INNER JOIN   [dbo].[MDCommodityClass] g  WITH (NOLOCK)
			   ON    g.FamilyID = d.CommodityFamilyID
		INNER JOIN   [dbo].MDCommodity f  WITH (NOLOCK)
			   ON    f.ClassID = g.CommodityClassID
			   AND   e.CommodityID = f.CommodityID;


		SELECT DISTINCT
			C.[CommodityFamilyID] [CommodityFamilyID]
			,A.[MasterCommodityID]
			,C.[Commodity Family]
			,A.[Name]
			,CONVERT (VARCHAR(1000), A.[Description]) AS [Description]
			,CASE WHEN A.[IsActive] = 1 THEN 'Active'
				  WHEN A.[IsActive] = 0 THEN 'Inactive'
				  WHEN A.[IsActive] = '' THEN  NULL
			END [Active]
			,cdc.[Email] [CreatedUser]
			,CONVERT(VARCHAR, A.[CreatedDate], 113) [CreatedDate]
			,cde.[Email] [EditUser]
			,CONVERT(VARCHAR, A.[EditDate], 113) [EditDate]
		INTO #CommodityType
		FROM
			[dbo].[MasterCommodity] A
		INNER JOIN [dbo].[LinkMasterSupplierCommodity] B WITH (NOLOCK) ON B.[MasterCommodityID] = A.[MasterCommodityID]
		INNER JOIN (SELECT
						[MasterSupplierIdentificationID]
					FROM
						[dbo].[MasterSupplierIdentification] WITH (NOLOCK)
					WHERE
						MasterSupplierIdentificationID = @SupplierIdentificationID
						AND SupplierRegistrationSecurityNumber = @SupplierRegistrationSecurityNumber
					) msi ON msi.[MasterSupplierIdentificationID] = B.[MasterSupplierIdentificationID]
		INNER JOIN @MasterCommodity C  ON C.[MasterCommodityID] = A.[MasterCommodityID]
		INNER JOIN [dbo].[ContactDetails] cdc WITH (NOLOCK) ON cdc.UserID = A.CreatedUserID
		INNER JOIN [dbo].[ContactDetails] cde WITH (NOLOCK) ON cde.UserID = A.EditUserID

--SELECT * FROM #CommodityType
		Update #CommodityType set [Commodity Family] = Replace([Commodity Family],'&','and') ;

		-- Add Locations --
		WITH CTE AS (

				Select  distinct ST2.CommodityFamilyID
				From #CommodityType ST2
		)
				
		SELECT DISTINCT 
			 b.CommodityFamilyID
			,b.MasterCommodityID
			,b.[Commodity Family]
			,b.Name
			,b.[Description]
			,b.[Active]
			,b.CreatedUser
			,b.CreatedDate
			,b.EditUser
			,b.EditDate
			INTO #FinalCommodityType
		from CTE a 
		INNER JOIN #CommodityType  b 
		ON a.CommodityFamilyID = b.CommodityFamilyID

		CREATE TABLE #FinalCommodityType2 (
			 [CommodityFamilyID] INT
			,[MasterCommodityID] INT
			,[Commodity Family] VARCHAR(8000)
			,[NAME] VARCHAR(8000)
			,[Description] VARCHAR(8000)
			,[Active] VARCHAR(8000)
			,[CreatedUser] VARCHAR(8000)
			,[CreatedDate] VARCHAR(40)
			,[EditUser] VARCHAR(8000)
			,[EditDate] VARCHAR(40));
		
		INSERT INTO #FinalCommodityType2
		SELECT 
			 CommodityFamilyID
			,MasterCommodityID
			,[Commodity Family]
			,Name
			,[Description]
			,[Active]
			,CreatedUser
			,CreatedDate
			,EditUser
			,EditDate 
		FROM #FinalCommodityType;

		CREATE TABLE #LLast
		([CommodityFamilyID] INT)

		INSERT INTO [#LLast]
		Select distinct ST2.CommodityFamilyID
			From  #FinalCommodityType2 ST2

				-- Pivot Data --
			SELECT   
			  DISTINCT CommodityFamilyID, TempPivot.Property, TempPivot.Value 
			  into #CommodityTypePvt
			FROM   
			  (SELECT   CommodityFamilyID,
						CONVERT(SQL_VARIANT,[Name]) AS [01.Name],
						CONVERT(SQL_VARIANT,[Description]) AS [02.Description],
						CONVERT(SQL_VARIANT,[Commodity Family]) AS [03.Commodity family],
						CONVERT(SQL_VARIANT,[Active]) AS [04.Active],
						CONVERT(SQL_VARIANT,CreatedUser) AS [05.Created by],
						CONVERT(SQL_VARIANT,CreatedDate) AS [06.Created date],
						CONVERT(SQL_VARIANT,EditUser) AS [07.Edit by],
						CONVERT(SQL_VARIANT,EditDate) AS [08.Edit date]
			   FROM #FinalCommodityType2) Person
			  UNPIVOT (Value For Property In (
						[03.Commodity family]
						)) AS TempPivot
						ORDER by CommodityFamilyID, TempPivot.Property;

Update #CommodityTypePvt set [CommodityFamilyID] = 1 where [CommodityFamilyID] 
in (select top 4 [CommodityFamilyID] from #CommodityTypePvt);

WITH CTEBankAccType AS (
			SELECT	MIN(fct.[CommodityFamilyID]) AS [CommodityFamilyID], 
					'00.SUPPLIER COMMODITIES'  AS AssociateType, 
					'' AS Col2, 
					'' AS Col3, 
					'' AS Col4, 
					'' AS Col5, 
					'' AS Col6, 
					'' AS Col7 
			  FROM    #FinalCommodityType fct 
		INNER JOIN  #CommodityTypePvt CTP 
				ON fct.[CommodityFamilyID] = CTP.[CommodityFamilyID]
		),
		FinalCTE AS (
		SELECT DISTINCT
					0 as [CommodityFamilyID],
					0 AS B,
					0 AS R,
					AssociateType AS Col1Property,
					Col2 AS Ba,
					Col3 AS Col1Val,
					Col4 AS Blank,
					Col5 AS Col2Property,
					Col6 AS Bi,
					Col7 AS Col2Val
		FROM		CTEBankAccType
		UNION
		SELECT	[CommodityFamilyID],
				1 AS B,
				1 AS R,
				Property AS Col1Property,
				'' AS Ba,
				Value AS Col1Val,
				'' AS Blank,
				NULL AS Col2Property,
				'' AS Bi,
				NULL AS Col2Val
		FROM	#CommodityTypePvt
		)
		SELECT
			[CommodityFamilyID],B,R,
			substring(Col1Property,4,len(Col1Property)) as Col1Property
			,Ba
			,Col1Val
			,Blank
			,substring(Col2Property,4,len(Col2Property)) as Col2Property
			,Bi
			,Col2Val
		INTO #THEEND
		FROM	FinalCTE
		ORDER BY	[CommodityFamilyID],B,R

		create table #THEEN ([CommodityFamilyID] INT
							,B INT 
							,R INT
							,Col1Property VARCHAR(8000)
							,Ba VARCHAR(8000)
							,Col1Val VARCHAR(8000)
							,Blank VARCHAR(8000)
							,Col2Property VARCHAR(8000)
							,Bi VARCHAR(8000)
							,Col2Val VARCHAR(8000));
		INSERT INTO #THEEN ([CommodityFamilyID],B,R,Col1Property,Ba,Col1Val,Blank,Col2Property,Bi,Col2Val)
		SELECT [CommodityFamilyID],B,R,CONVERT(VARCHAR(8000),Col1Property)AS Col1Property ,Ba,
								CONVERT(VARCHAR(8000),Col1Val) as Col1Val ,Blank,Col2Property,Bi,Col2Val FROM #THEEND


		Select distinct ST2.B as B,
					(
						Select  ST1.Col1Val + '; ' AS [text()]
						From #THEEN ST1
						Where ST1.B = ST2.B
						ORDER BY ST1.B
						For XML PATH ('')
					) Col1Val
					into #break
				From #THEEN ST2
				where ST2.B = 1

		UNION 		Select distinct ST2.B as B,''  AS Col1Val
				From #THEEN ST2
				where ST2.B = 0

				--select * from #break

	SELECT	DISTINCT
			 a.Col1Property
			,a.Ba
			,B.Col1Val
			,a.Blank
			,NULL  as Col2Property
			,Bi
			,NULL AS Col2Val
			,A.B 
		FROM	#THEEN a
		inner join #break b
		ON A.B =B.B
		ORDER BY	A.B 


		-- Drop temp Tables --
		IF OBJECT_ID('tempdb..#CommodityType') IS NOT NULL
			DROP TABLE #CommodityType;
		IF OBJECT_ID('tempdb..#FinalCommodityType') IS NOT NULL
			DROP TABLE #FinalCommodityType;
		IF OBJECT_ID('tempdb..#FinalCommodityType2') IS NOT NULL
			DROP TABLE #FinalCommodityType2;
		IF OBJECT_ID('tempdb..#CommodityTypePvt') IS NOT NULL
			DROP TABLE #CommodityTypePvt;
		IF OBJECT_ID('tempdb..#LLast') IS NOT NULL
			DROP TABLE #LLast;

    END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTExecSupplierIndustryClassification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Contacts Data per supplier
-- =======================================================================

CREATE PROCEDURE [dbo].[RPTExecSupplierIndustryClassification]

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

		IF OBJECT_ID('tempdb..#SupplierAddr') IS NOT NULL
			DROP TABLE #SupplierAddr;
		IF OBJECT_ID('tempdb..#SupplierAddrPvt') IS NOT NULL
			DROP TABLE #SupplierAddrPvt;
		IF OBJECT_ID('tempdb..#SupplierAddrPvtT') IS NOT NULL
			DROP TABLE #SupplierAddrPvtT;


		-- Get Data --

		DECLARE @MasterIndustryClassification TABLE 
		        (ID [int] IDENTITY(1,1) NOT NULL,
				 MasterIndustryClassificationID	INT  NULL,
			     MasterSupplierIdentificationID INT  NULL,
			     MDIndustryClassificationID	INT  NULL,
				 [MainGroup] VARCHAR(1000)  NULL,
				 [PLaceholder] VARCHAR(100)  NULL,
				 [Division] VARCHAR(2000)  NULL,
				 [Annual turnover percentage ranking] VARCHAR(1000)  NULL,
				 IndustryClassificationID INT  NULL,
				 ParentIndustryClassificationID INT  NULL,
				 CoreIndustryIndicator VARCHAR(1000)  NULL,
				createddate VARCHAR(100) NULL,
				editdate VARCHAR(100) NULL,
				EditUser VARCHAR(100) NULL,
				CreatedUser VARCHAR(100) NULL);

		INSERT INTO @MasterIndustryClassification
				 (MasterIndustryClassificationID,
			     MasterSupplierIdentificationID,
			     MDIndustryClassificationID,
				 [MainGroup],
				 [PLaceholder],
				 [Division],
				 [Annual turnover percentage ranking],
				 IndustryClassificationID,
				 ParentIndustryClassificationID,
				 CoreIndustryIndicator,
				 createddate,
				 CreatedUser,
				 editdate,
				 EditUser
				)
		Select 	
			 mic.MasterIndustryClassificationID	
			,mic.MasterSupplierIdentificationID
			,mic.MDIndustryClassificationID	
			,CASE WHEN mdic.Name IS NOT NULL THEN NULL ELSE mdicor.Name END AS MainGroup
			,NULL AS PLaceholder		
			,mdic.Name	as Division
			,mic.PercentageRanking	
			,mdic.IndustryClassificationID	
			,mdic.ParentIndustryClassificationID
			,NULL AS CoreIndustryIndicator 
			,NULL
			,NULL
			,NULL
			,NULL
		from  MasterIndustryClassification mic
		inner join MDIndustryClassification mdic 
		on mdic.IndustryClassificationID = mic.MDIndustryClassificationID
		inner join MDIndustryClassification mdicor
		on mdicor.IndustryClassificationID = mdic.ParentIndustryClassificationID
		inner join MasterSupplierIdentification msi
		on msi.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
		AND mic.MasterSupplierIdentificationID = @SupplierIdentificationID
        INNER JOIN [dbo].[ContactDetails] cdc ON cdc.[UserID] = mic.[CreatedUserID]
        INNER JOIN [dbo].[ContactDetails] cde ON cde.[UserID] = mic.[EditUserID]
		and mic.CoreIndustryIndicator = 1
UNION
		Select 	
			 NULL
			,NULL
			,mdic.ParentIndustryClassificationID
			,mdicor.Name
			,'NULL' AS PLaceholder	
			,NULL
			,NULL
			,NULL	
			,mdic.ParentIndustryClassificationID
			,Case when CoreIndustryIndicator = 1 then mdic.Name else NULL END 
			,CONVERT(varchar, mic.CreatedDate,113)
			,cdc.Email
			,CONVERT(varchar, mic.EditDate,113)
			,cde.Email  
		from  MasterIndustryClassification mic
		inner join MDIndustryClassification mdic 
		on mdic.IndustryClassificationID = mic.MDIndustryClassificationID
		inner join MDIndustryClassification mdicor
		on mdicor.IndustryClassificationID = mdic.ParentIndustryClassificationID
		inner join MasterSupplierIdentification msi
		on msi.MasterSupplierIdentificationID = mic.MasterSupplierIdentificationID
		AND mic.MasterSupplierIdentificationID = @SupplierIdentificationID
        INNER JOIN [dbo].[ContactDetails] cdc ON cdc.[UserID] = mic.[CreatedUserID]
        INNER JOIN [dbo].[ContactDetails] cde ON cde.[UserID] = mic.[EditUserID]
		ORDER BY mdic.ParentIndustryClassificationID


		DELETE FROM @MasterIndustryClassification 
			   WHERE PLaceholder = 'NULL' AND CoreIndustryIndicator IS NULL 
			   AND MainGroup  in (SELECT maingroup FROM @MasterIndustryClassification 
								  GROUP BY maingroup HAVING COUNT (maingroup)>1) ;
		Update @MasterIndustryClassification set PLaceholder = null where CoreIndustryIndicator IS not NULL  ;
		Update @MasterIndustryClassification set MainGroup = Division where MainGroup IS  NULL  ;

		
		DECLARE @main VARCHAR(4000) = (SELECT  MainGroup + '; ' AS [text()]
					FROM @MasterIndustryClassification 
					FOR XML PATH (''))
		UPDATE @MasterIndustryClassification 
		SET MainGroup = @main ,PLaceholder = null,Division = null,[Annual turnover percentage ranking] = null,
			CoreIndustryIndicator= null,
			createddate = null,CreatedUser = null,editdate = null,EditUser = null
		WHERE id = 1
		DELETE FROM @MasterIndustryClassification where id >1

		-- Pivot Data --
		SELECT   
		  ParentIndustryClassificationID, 1 as C, 1 AS B, TempPivot.Property, TempPivot.Value 
		INTO #SupplierAddrPvtT
		FROM   
		  (SELECT   [ParentIndustryClassificationID],
					 CONVERT(SQL_VARIANT,MainGroup) AS [Main group],
					 CONVERT(SQL_VARIANT,PLaceholder) AS [PLaceholder],
					 CONVERT(SQL_VARIANT,Division) AS [Division] ,
					 CONVERT(SQL_VARIANT,[Annual turnover percentage ranking]) AS [% share of annual turnover],
					 CONVERT(SQL_VARIANT,CoreIndustryIndicator) AS [Core industry],
					 CONVERT(SQL_VARIANT,createddate) AS [Created date],
				     CONVERT(SQL_VARIANT,CreatedUser ) AS [Created by],
					 CONVERT(SQL_VARIANT,editdate) AS [Edit date],
				     CONVERT(SQL_VARIANT,EditUser ) AS [Edit by]
		   FROM @MasterIndustryClassification) Person
		  UNPIVOT (Value For Property In (
					[Main group],
					[PLaceholder],
					[Division],
					[% share of annual turnover],
					[Core industry],
					[Created date],
				    [Created by],
					[Edit date],
				    [Edit by]
					)) AS TempPivot;


					update #SupplierAddrPvtT set C = 2  where Property in ('PLaceholder','% share of annual turnover','Core industry','Created by','Edit by');
					update #SupplierAddrPvtT set B = ParentIndustryClassificationID  ;
					select  ParentIndustryClassificationID,  C,B,ROW_NUMBER() OVER (ORDER BY [ParentIndustryClassificationID]) AS R, DENSE_RANK() OVER (ORDER BY [ParentIndustryClassificationID]) AS D ,Property, [Value] INTO #SupplierAddrPvt from #SupplierAddrPvtT;
					update #SupplierAddrPvt set R = R-1 WHERE C=2 ;


			-- Create Commont Table expression to format data to fit report --
		WITH CTE AS   
		(
			   SELECT ParentIndustryClassificationID, C,B,R,D ,Property, [Value] FROM  #SupplierAddrPvt
		), CTEWITHBLANKS AS 
		(
			SELECT 
						CTE1.ParentIndustryClassificationID,
						CTE1.B,
						CTE1.R,
						CTE1.D,
						CTE1.Property AS Col1Property,
						CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			LEFT JOIN   CTE AS CTE2
						ON     CTE2.C = 2
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE1.C = 1
			UNION
				SELECT 
						CTE2.ParentIndustryClassificationID,
						CTE2.B,
						CTE2.R,
						CTE2.D,
						CTE1.Property AS Col1Property,
						CTE1.Value AS Col1Val,
						NULL AS Blank,
						CTE2.Property AS Col2Property,
						CTE2.Value AS Col2Val
			FROM        CTE AS CTE1
			RIGHT JOIN   CTE AS CTE2
						ON     CTE1.C = 1
						AND    CTE2.R = CTE1.R
						AND	   CTE2.B = CTE1.B
			WHERE       CTE2.C = 2
			UNION
			SELECT DISTINCT CTE.ParentIndustryClassificationID,
							CTE.B,
							100 AS R,
							CTE.D,
							'',
							'',
							'',
							'',
							''
			FROM			CTE
		),
		CTEAddrType AS 
		(
			SELECT sadr.[ParentIndustryClassificationID], 
			'INDUSTRY CLASSIFICATION ' + CAST(CTEWITHBLANKS.D AS varchar)  AS AddressType, 
			'' AS Col2, 
			'' AS Col3, 
			'' AS Col4, 
			'' AS Col5, 
			'' AS Col6, 
			'' AS Col7 
			FROM @MasterIndustryClassification sadr 
	  INNER JOIN CTEWITHBLANKS 
			  ON sadr.[ParentIndustryClassificationID] = CTEWITHBLANKS.[ParentIndustryClassificationID]
		),
		FinalCTE AS 
		(
		SELECT DISTINCT
					CTEAddrType.ParentIndustryClassificationID,
					0 AS B,
					0 AS R,
					AddressType AS Col1Property,
					Col2 AS Ba,
					Col3 AS Col1Val,
					Col4 AS Blank,
					Col5 AS Col2Property,
					Col6 AS Bi,
					Col7 AS Col2Val
		FROM		CTEAddrType
		INNER JOIN CTEWITHBLANKS
				ON CTEAddrType.ParentIndustryClassificationID = CTEWITHBLANKS.ParentIndustryClassificationID
		UNION
		SELECT	ParentIndustryClassificationID,
				B,
				R,
				Col1Property,
				'' AS Ba,
				Col1Val,
				Blank,
				Col2Property,
				'' AS Bi,
				Col2Val
		FROM	CTEWITHBLANKS
		) 
		SELECT
			Col1Property,
			Ba,
			Col1Val,
			Blank,
			Col2Property,
			Bi,
			Col2Val
		FROM	FinalCTE
		ORDER BY	ParentIndustryClassificationID,B,R

	-- Drop temp Tables --
		IF OBJECT_ID('tempdb..@MasterIndustryClassification') IS NOT NULL
			DROP TABLE #SupplierAddr;
		IF OBJECT_ID('tempdb..#SupplierAddrPvt') IS NOT NULL
			DROP TABLE #SupplierAddrPvt;
		IF OBJECT_ID('tempdb..#SupplierAddrPvtT') IS NOT NULL
			DROP TABLE #SupplierAddrPvtT;

    END
GO

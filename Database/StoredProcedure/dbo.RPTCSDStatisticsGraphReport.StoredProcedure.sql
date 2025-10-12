USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDStatisticsGraphReport]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================================
-- Author:		Thuli Chamane
-- Create date: 2015-10-07
-- Description:	Draw graph of Supplier increase per week
-- Usage:		EXEC  [dbo].[RPTCSDStatisticsGraphReport]
-- ========================================================================================
CREATE PROCEDURE [dbo].[RPTCSDStatisticsGraphReport]

AS
	BEGIN
			SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

				IF OBJECT_ID('tempdb..#YW') IS NOT NULL
				DROP TABLE #YW;
				IF OBJECT_ID('tempdb..#YWMax') IS NOT NULL
				DROP TABLE #YWMax;
				IF OBJECT_ID('tempdb..#Graphicaldata') IS NOT NULL
				DROP TABLE #Graphicaldata;
				IF OBJECT_ID('tempdb..#Finito') IS NOT NULL
				DROP TABLE #Finito;

			---Set Monday as start of new week 
			SET DATEFIRST 1 

			--Insert data into temp adding week number
			SELECT DateStatisticsLogged,MasterRecords,DATEPART(wk, DateStatisticsLogged) AS YWEEK,
					(CONVERT(VARCHAR, DateStatisticsLogged, 23)) AS DateStatisticsLoggedDate, datename(dw,DateStatisticsLogged) AS TheDayOfWeek
			  INTO #YW 
			  FROM SystemStatisticsLogging

			--USE week number AND MasterRecords
			SELECT	MAX(MasterRecords) AS MasterRecords,YWEEK AS [YearWeek]
			  INTO	#YWMax
			  FROM	#YW 
		  GROUP BY	YWEEK
		 
		CREATE TABLE #Graphicaldata (
									MasterRecords INT , 
									YWEEK INT ,
									Ayweek INT ,
									[Delta] INT)

			INSERT	INTO #Graphicaldata (MasterRecords,YWEEK,Ayweek,[Delta])
			SELECT	TOP 1 MasterRecords, 
					[YearWeek]
					,0  AS Ayweek,
					 0 AS [Delta]
			 FROM	 #YWMax
		 ORDER BY	 [YearWeek] 


			INSERT	INTO #Graphicaldata (MasterRecords,YWEEK,Ayweek,[Delta])
			SELECT	b.MasterRecords,b.[YearWeek],a.[YearWeek] ,b.MasterRecords-a.MasterRecords AS [Delta]
			  FROM	#YWMax a
		INNER JOIN	#YWMax b
				ON	a.[YearWeek]= b.[YearWeek] - 1
 
		 SELECT DISTINCT convert(INT,a.MasterRecords) AS MasterRecords ,
				convert(INT,a.YWEEK) AS YWEEK,
				convert(INT,a.Delta) AS Delta ,
				MAX(b.DateStatisticsLoggedDate) AS DateStatisticsLoggedDate ,
				MAX(b.TheDayOfWeek) AS TheDayOfWeek
		   INTO #Finito
		   FROM #Graphicaldata a
	 INNER JOIN	#YW b
			 ON a.MasterRecords = b.MasterRecords
			AND a.YWEEK =b.YWEEK
			AND b.DateStatisticsLoggedDate in (select max(DateStatisticsLoggedDate) from #YW group by  YWEEK)
	   GROUP BY a.YWEEK,a.MasterRecords,b.DateStatisticsLoggedDate,b.TheDayOfWeek,a.Delta
	   ORDER BY YWEEK

	   SELECT  MasterRecords
			  ,TheDayOfWeek+': '+DateStatisticsLoggedDate AS YWEEK
			  ,Delta
	     FROM #Finito
	   ORDER BY YWEEK


				IF OBJECT_ID('tempdb..#YW') IS NOT NULL
				DROP TABLE #YW;
				IF OBJECT_ID('tempdb..#YWMax') IS NOT NULL
				DROP TABLE #YWMax;
				IF OBJECT_ID('tempdb..#Graphicaldata') IS NOT NULL
				DROP TABLE #Graphicaldata;
				IF OBJECT_ID('tempdb..#Finito') IS NOT NULL
				DROP TABLE #Finito;


    END
GO

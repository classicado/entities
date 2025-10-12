USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDStatisticsLineGraphReport]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[RPTCSDStatisticsLineGraphReport]


AS
	BEGIN

			SET NOCOUNT ON;
					SET transaction isolation level read uncommitted;

			--USE week number AND MasterRecords
				IF OBJECT_ID('tempdb..#YW') IS NOT NULL
				DROP TABLE #YW;
				IF OBJECT_ID('tempdb..#YWMax') IS NOT NULL
				DROP TABLE #YWMax;
				IF OBJECT_ID('tempdb..#Graphicaldata') IS NOT NULL
				DROP TABLE #Graphicaldata;
				IF OBJECT_ID('tempdb..#GraphicaldataWD') IS NOT NULL
				DROP TABLE #GraphicaldataWD;

			---Set Monday as start of new week 
			SET DATEFIRST 1 


			--Insert data into temp adding week number

		CREATE TABLE #YW ([DataID] [int] IDENTITY(1,1) NOT NULL,
									DateStatisticsLogged DATETIME , 
									MasterRecords INT  ,
									YWeekMaxDate VARCHAR(80),
									YWEEK INT,
									[WeekDay] VARCHAR(30))


			INSERT #YW(DateStatisticsLogged,MasterRecords,YWEEK,[WeekDay])
			SELECT DateStatisticsLogged,MasterRecords,
					DATEPART(wk, DateStatisticsLogged),datename(dw,DateStatisticsLogged)
			  FROM SystemStatisticsLogging
			  ORDER BY DateStatisticsLogged ASC

			--Insert delta

		CREATE TABLE #Graphicaldata (
									[DataID] INT,
									MasterRecords INT , 
									YWEEK INT  ,
									Ayweek INT ,
									[Delta] INT ,
									DateStatisticsLogged DATETIME,
									YWeekMaxDate VARCHAR(10),
									[WeekDay] VARCHAR(20),
									YearWeek_Sun_Date VARCHAR(100))

			INSERT	INTO #Graphicaldata ([DataID],MasterRecords,YWEEK,Ayweek,[Delta],[WeekDay],YWeekMaxDate,DateStatisticsLogged)
			SELECT	B.[DataID],b.MasterRecords,b.YWEEK,b.[DataID] ,b.MasterRecords-a.MasterRecords ,a.[WeekDay],'1900-01-01', b.DateStatisticsLogged
			  FROM	#YW a
		INNER JOIN	#YW b
				ON	a.[DataID]= b.[DataID] - 1
				UNION 
			SELECT	a.[DataID],a.MasterRecords,a.YWEEK,0 ,0 ,a.[WeekDay],'1900-01-01', a.DateStatisticsLogged
			  FROM	#YW a
			 WHERE a.[DataID]= 1




			UPDATE	a SET a.YWeekMaxDate = (convert(varchar, a.DateStatisticsLogged, 23))
			  FROM	#Graphicaldata a 

			   

		CREATE TABLE #GraphicaldataWD (
									[DataID] INT,
									MasterRecords INT , 
									YWEEK INT  ,
									Ayweek INT ,
									Delta INT ,
									YWeekMaxDate VARCHAR(10),
									DateStatisticsLogged DATETIME,
									[WeekDay] VARCHAR(20))

		    INSERT	INTO #GraphicaldataWD ([DataID],MasterRecords,YWEEK,Delta,YWeekMaxDate,[WeekDay],DateStatisticsLogged)
			SELECT [DataID],MasterRecords,YWEEK,Delta,YWeekMaxDate,datename(dw,YWeekMaxDate),DateStatisticsLogged
			  FROM #Graphicaldata 
		  ORDER BY YWEEK

		   SELECT   MasterRecords,
					YWEEK,
					Delta,
					YWeekMaxDate,
					DateStatisticsLogged,
					[WeekDay]
		     FROM	#GraphicaldataWD
		 ORDER BY	DateStatisticsLogged 


				IF OBJECT_ID('tempdb..#YW') IS NOT NULL
				DROP TABLE #YW;
				IF OBJECT_ID('tempdb..#YWMax') IS NOT NULL
				DROP TABLE #YWMax;
				IF OBJECT_ID('tempdb..#Graphicaldata') IS NOT NULL
				DROP TABLE #Graphicaldata;
				IF OBJECT_ID('tempdb..#GraphicaldataWD') IS NOT NULL
				DROP TABLE #GraphicaldataWD;


    END
GO

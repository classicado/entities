USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDStatisticsDataReport]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================================
-- Author:		Thuli Chamane
-- Create date: 2015-10-12
-- Description:	
-- Usage:		EXEC  [dbo].[RPTCSDStatisticsDataReport]
-- ========================================================================================
CREATE PROCEDURE [dbo].[RPTCSDStatisticsDataReport]

AS
	BEGIN
			SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

				IF OBJECT_ID('tempdb..#YWA') IS NOT NULL
				DROP TABLE #YWA;

		CREATE TABLE #YWA ([DataID] [int] IDENTITY(1,1) NOT NULL
				,[DateStatisticsLogged] DATETIME
				,[Users] INT
				,[UsersActive] INT
				,[UsersLoggedIn] INT
				,[OosUsersLoggedIn] INT
				,[RequestRecords]INT
				,[RequestRecordsClosed] INT
				,[RequestRecordsActive]INT
				,[MasterRecords] INT
				,[NonMasterRequests] INT
				,[LogEntries] INT
				,[SupportRequests] INT);

		INSERT INTO #YWA ([DateStatisticsLogged] 
				,[Users] 
				,[UsersActive] 
				,[UsersLoggedIn]
				,[OosUsersLoggedIn]
				,[RequestRecords]
				,[RequestRecordsClosed]
				,[RequestRecordsActive]
				,[MasterRecords]
				,[NonMasterRequests]
				,[LogEntries]
				,[SupportRequests])
		SELECT	TOP 24 [DateStatisticsLogged]
				,[Users]
				,[UsersActive]
				,[UsersLoggedIn]
				,[OosUsersLoggedIn]
				,[RequestRecords]
				,[RequestRecordsClosed]
				,[RequestRecordsActive]
				,[MasterRecords]
				,[NonMasterRequests]
				,[LogEntries]
				,[SupportRequests]
		FROM	[dbo].[SystemStatisticsLogging] WITH(NOLOCK)
	ORDER BY	[DateStatisticsLogged] DESC;


WITH CTE AS
(
		SELECT	 0 AS [DataID]
				,'1900-01-01 00:00:00.000' AS [DateStatisticsLogged]
				,'Delta:' AS [Delta]
				,MAX([Users]) - MIN([Users]) AS [Users]
				,MAX([UsersActive]) - MIN([UsersActive]) AS [UsersActive]
				,NULL AS [UsersLoggedIn]
				,NULL AS [OosUsersLoggedIn]
				,MAX([RequestRecords]) - MIN([RequestRecords]) AS [RequestRecords]
				,MAX([RequestRecordsClosed]) - MIN([RequestRecordsClosed]) AS [RequestRecordsClosed]
				,NULL AS [RequestRecordsActive]
				,MAX([MasterRecords]) - MIN([MasterRecords]) AS [MasterRecords]
				,NULL AS [NonMasterRequests]
				,MAX([LogEntries]) - MIN([LogEntries]) AS [LogEntries]
				,MAX([SupportRequests]) - MIN([SupportRequests]) [SupportRequests]
		FROM	#YWA
		UNION 
		SELECT	 [DataID]
				,[DateStatisticsLogged]
				,NULL AS [Delta]
				,[Users]
				,[UsersActive]
				,[UsersLoggedIn]
				,[OosUsersLoggedIn]
				,[RequestRecords]
				,[RequestRecordsClosed]
				,[RequestRecordsActive]
				,[MasterRecords]
				,[NonMasterRequests]
				,[LogEntries]
				,[SupportRequests]
		FROM	#YWA
)

		SELECT	CASE WHEN [DateStatisticsLogged] = '1900-01-01 00:00:00.000' THEN NULL ELSE [DateStatisticsLogged] END AS [DateStatisticsLogged]
				,[Delta]
				,[Users]
				,[UsersActive]
				,[UsersLoggedIn]
				,[OosUsersLoggedIn]
				,[RequestRecords]
				,[RequestRecordsClosed]
				,[RequestRecordsActive]
				,[MasterRecords]
				,[NonMasterRequests]
				,[LogEntries]
				,[SupportRequests]
		 FROM	 CTE
	 ORDER BY	[DataID]


 				IF OBJECT_ID('tempdb..#YWA') IS NOT NULL
				DROP TABLE #YWA;



    END
GO

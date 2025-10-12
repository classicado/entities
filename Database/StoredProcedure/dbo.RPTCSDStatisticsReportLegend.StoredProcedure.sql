USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTCSDStatisticsReportLegend]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================================
-- Author:		Thuli Chamane
-- Create date: 2015-10-07
-- Description:	Mini Summary on Side
-- Usage:		EXEC  [dbo].[RPTCSDStatisticsReportLegend]
-- ========================================================================================
CREATE PROCEDURE [dbo].[RPTCSDStatisticsReportLegend]

AS
	BEGIN
			SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

				IF OBJECT_ID('tempdb..#StatisticsReportLegend') IS NOT NULL
				DROP TABLE #StatisticsReportLegend;
		
		CREATE TABLE #StatisticsReportLegend (
						Legend varchar(30),
						[Description] varchar(500))


			  INSERT	INTO #StatisticsReportLegend (Legend,[Description])
			  SELECT  'Users' ,'Number of users Registered on CSD'
		UNION
			  SELECT  'Active Users' ,'Users that are active on CSD at the point in time of storing report stats'
		UNION
			  SELECT  'Users Logged In' ,'Users that were Logged in within the 2 hours before statistics were pulled.'
		UNION
			  SELECT  'Oos Users Logged In' ,'Organ of state users that were Logged in within the 2 hours before statistics were pulled.'
		UNION
			  SELECT  'Request Records' ,'All requests created, irrespective of status (therefore Active and Inactive requests).  Inactive requests are requests that has been submitted to the Supplier Master and therefore closed'
		UNION
			  SELECT  'Closed Requests' ,'All request Records that have been closed (by submitting the request)'
		UNION
			  SELECT  'Active Requests' ,'Number of all requests that still needs to be submitted ? this will include Non Master Requests, as well as requests where a Master Supplier Record is being edited, but changes have not yet been submitted to the Master record.'
		UNION
			  SELECT  'Master Records' ,'All records that have been successfully submitted'
		UNION
			  SELECT  'Non Master Requests' ,'Requests that have never been submitted before - meaning that a Supplier Record has never been submitted and they have therefore not yet received a Master Supplier number and security code'
		UNION
			  SELECT  'Log Entries'  ,'Activity logs that have been captured'
		UNION
			  SELECT  'Support Requests' ,'Requests for Support that have been received'
 		UNION
			  SELECT  'Delta' ,'Variance between 48hrs ago and now'
 
			  SELECT Legend,[Description]
			   FROM  #StatisticsReportLegend

				IF OBJECT_ID('tempdb..#StatisticsReportLegend') IS NOT NULL
				DROP TABLE #StatisticsReportLegend;


    END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTConfigDiscrepancies]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================================
-- Author:		Thuli Chamane
-- Create date: 2015-09-28
-- Description:	Send email to CSD Support about changes in config table
-- Usage:		EXEC  [dbo].[RPTConfigDiscrepancies]
-- ========================================================================================
CREATE PROCEDURE [dbo].[RPTConfigDiscrepancies]

AS
	BEGIN
			SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;

					IF OBJECT_ID('tempdb..#Discrepancies') IS NOT NULL
					DROP TABLE #Discrepancies;
					IF OBJECT_ID('tempdb..#DiscrepanciesResults') IS NOT NULL
					DROP TABLE #DiscrepanciesResults;


			--[SystemConfiguration] and [SystemConfigurationDefaults] into a table

			SELECT		a.[Key] as Current_System_Key, a.[Value] AS Current_System_Value ,b.[Key] AS DefaultKey, b.[Value] AS DefaultValue, 'No discrepancies found between tables' AS  Discrepancy
			  INTO		#Discrepancies
			  FROM		[SystemConfiguration] a
		 LEFT JOIN		[SystemConfigurationDefaults] b
				ON		a.[key] = b.[key]

		UNION 

			SELECT		a.[Key] as Current_System_Key, a.[Value] AS Current_System_Value ,b.[Key] AS DefaultKey, b.[Value] AS DefaultValue, 'No discrepancies found between tables' AS  Discrepancy
			  FROM		[SystemConfiguration] a
		RIGHT JOIN		[SystemConfigurationDefaults] b
				ON		a.[key] = b.[key]


			UPDATE #Discrepancies SET Discrepancy = 'Default Key Missing' ,Current_System_Key = 'Missing' , Current_System_Value = 'Missing' WHERE Current_System_Key IS NULL AND Current_System_Value IS NULL
			UPDATE #Discrepancies SET Discrepancy = 'New Key Added', DefaultKey = 'Not in Default' , DefaultValue = 'Not in Default'  WHERE  DefaultKey IS NULL AND DefaultValue IS NULL
			UPDATE #Discrepancies SET Discrepancy = 'Default Value Changed' WHERE Current_System_Value <> DefaultValue AND Current_System_Key = [DefaultKey]

			SELECT [DefaultKey]
					,[DefaultValue]
					,[Current_System_Value] 
					,Discrepancy
			 FROM  #Discrepancies 
			 WHERE Discrepancy != 'No discrepancies found between tables'
			 UNION 
			 SELECT 
					'N/A' AS [DefaultKey]
					,'N/A' AS [DefaultValue]
					,'N/A' AS [Current_System_Value]
					,'No discrepancies found between tables'  AS Discrepancy
			 FROM  #Discrepancies 
			 WHERE (SELECT COUNT(1) FROM #Discrepancies WHERE Discrepancy != 'No discrepancies found between tables') = 0;

		 
				IF OBJECT_ID('tempdb..#Discrepancies') IS NOT NULL
				DROP TABLE #Discrepancies;
				IF OBJECT_ID('tempdb..#DiscrepanciesResults') IS NOT NULL
				DROP TABLE #DiscrepanciesResults;

    END
GO

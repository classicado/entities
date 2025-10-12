USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetHourlyCSDReportStatsFromReportsServerBreakdownHTML]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ===================================================================================================
-- Author: Adolf Mapadimeng
-- Create date: 10-01-2023.

-- Description:
-- ===================================================================================================
CREATE PROCEDURE [dbo].[GetHourlyCSDReportStatsFromReportsServerBreakdownHTML]
	@StartDate  date = null,
	@EndDate date = null,
	@htmlTable NVARCHAR(MAX) OUTPUT
AS
BEGIN

	SET @StartDate  = ISNULL(@StartDate ,  cast( DATEADD(DAY, -1,GETDATE()) as date) )
	SET @EndDate    = ISNULL(@EndDate ,  cast ( GETDATE()  as date)  )

	DROP TABLE IF EXISTS #TempExecutionSummary

	-- Create a temporary table to store the execution summary
	CREATE TABLE #TempExecutionSummary (
		ExecutionHour INT,
		ReportName NVARCHAR(255),  -- Add the column for report name
		ExecutionCount INT,
		ErrorExecutionCount INT,
		ErrorExecutionCountPercentage FLOAT,
		SuccessfulExecutionCount INT,
		SuccessfulExecutionCountPercentage FLOAT,
		AverageExecutionTimeInSeconds FLOAT,
		MaxExecutionTimeInSeconds FLOAT
	)

	-- Insert data into the temporary table
	INSERT INTO #TempExecutionSummary (
		ExecutionHour,
		ReportName,  -- Add the column for report name
		ExecutionCount,
		ErrorExecutionCount,
		ErrorExecutionCountPercentage,
		SuccessfulExecutionCount,
		SuccessfulExecutionCountPercentage,
		AverageExecutionTimeInSeconds,
		MaxExecutionTimeInSeconds
	)
	SELECT  
		DATEPART(HOUR, EL.TimeStart) AS ExecutionHour,
		C.Name AS ReportName,  -- Retrieve the report name from dbo.Catalog as ReportName
		COUNT(*) AS ExecutionCount,
		SUM(CASE WHEN EL.Status <> 'rsSuccess' THEN 1 ELSE 0 END) AS ErrorExecutionCount, 
		ROUND(100.0 * SUM(CASE WHEN EL.Status <> 'rsSuccess' THEN 1 ELSE 0 END) / COUNT(*), 2) AS ErrorExecutionCountPercentage,
		SUM(CASE WHEN EL.Status = 'rsSuccess' THEN 1 ELSE 0 END) AS SuccessfulExecutionCount,
		ROUND(100.0 * SUM(CASE WHEN EL.Status = 'rsSuccess' THEN 1 ELSE 0 END) / COUNT(*), 2) AS SuccessfulExecutionCountPercentage,
		AVG(DATEDIFF(SECOND, EL.TimeStart, EL.TimeEnd)) AS AverageExecutionTimeInSeconds,
		MAX(DATEDIFF(SECOND, EL.TimeStart, EL.TimeEnd)) AS MaxExecutionTimeInSeconds
	FROM
		[PRODCSDSQLV1\SQL2012].[ReportServer$SQL2012].dbo.ExecutionLog AS EL
		INNER JOIN [PRODCSDSQLV1\SQL2012].[ReportServer$SQL2012].dbo.Catalog AS C ON EL.ReportID = C.ItemID
	WHERE
		CAST(EL.TimeStart AS DATE) >= @StartDate 
	GROUP BY 
		DATEPART(HOUR, EL.TimeStart),
		C.Name  -- Add the column for report name in the GROUP BY clause

	-- Generate HTML table
	-- DECLARE @htmlTable VARCHAR(MAX)

	SELECT  
		@htmlTable = '
		<table style="border-collapse: collapse;">
			<thead>
				<tr>
					<th style="border: 1px solid black; padding: 5px;">Execution Hour</th>
					<th style="border: 1px solid black; padding: 5px;">Report Name</th>
					<th style="border: 1px solid black; padding: 5px;">Execution Count</th>
					<th style="border: 1px solid black; padding: 5px;">Error Execution Count</th>
					<th style="border: 1px solid black; padding: 5px;">Error Execution Count Percentage</th>
					<th style="border: 1px solid black; padding: 5px;">Successful Execution Count</th>
					<th style="border: 1px solid black; padding: 5px;">Successful Execution Count Percentage</th>
					<th style="border: 1px solid black; padding: 5px;">Average Execution Time In Seconds</th>
					<th style="border: 1px solid black; padding: 5px;">Max Execution Time In Seconds</th>
				</tr>
			</thead>
			<tbody>'
			+ (
				SELECT  STRING_AGG(CAST(
							'<tr style="border: 1px solid black; padding: 5px; background-color: ' 
								+ CASE WHEN ExecutionHour % 2 = 0 THEN '#F2F2F2' ELSE '#FFFFFF' END + ';">' +
								
								'<td style="border: 1px solid black; padding: 5px;">' + CAST(ExecutionHour AS VARCHAR(10)) + '</td> 
								<td style="border: 1px solid black; padding: 5px;">' + ReportName + '</td>  
								<td style="border: 1px solid black; padding: 5px;">' + CAST(ExecutionCount AS VARCHAR(10)) + '</td>
								<td style="border: 1px solid black; padding: 5px;">' + CAST(ErrorExecutionCount AS VARCHAR(10)) + '</td>
								<td style="border: 1px solid black; padding: 5px;">' + CAST(ErrorExecutionCountPercentage AS VARCHAR(10)) + '</td>
								<td style="border: 1px solid black; padding: 5px;">' + CAST(SuccessfulExecutionCount AS VARCHAR(10)) + '</td>
								<td style="border: 1px solid black; padding: 5px;">' + CAST(SuccessfulExecutionCountPercentage AS VARCHAR(10)) + '</td>
								<td style="border: 1px solid black; padding: 5px;">' + CAST(AverageExecutionTimeInSeconds AS VARCHAR(10)) + '</td>
								<td style="border: 1px solid black; padding: 5px;">' + CAST(MaxExecutionTimeInSeconds AS VARCHAR(10)) + '</td>
							</tr>' AS VARCHAR(MAX)), CHAR(10))
				FROM (
					SELECT TOP 1000
						ExecutionHour,
						ReportName,
						ExecutionCount,
						ErrorExecutionCount,
						ErrorExecutionCountPercentage,
						SuccessfulExecutionCount,
						SuccessfulExecutionCountPercentage,
						AverageExecutionTimeInSeconds,
						MaxExecutionTimeInSeconds
					FROM #TempExecutionSummary  
					ORDER BY ExecutionHour DESC,ExecutionCount DESC 
				) AS OrderedSummary
			) + '
			</tbody>
		</table>'

	-- Drop the temporary table
	DROP TABLE #TempExecutionSummary

	-- SELECT @htmlTable AS HtmlTableResult
END
GO

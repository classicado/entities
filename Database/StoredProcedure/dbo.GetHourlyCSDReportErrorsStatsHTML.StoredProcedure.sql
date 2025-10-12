USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetHourlyCSDReportErrorsStatsHTML]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetHourlyCSDReportErrorsStatsHTML]
	@StartDate date = null,
	@EndDate date = null,
	@htmlTable NVARCHAR(MAX) OUTPUT
AS
BEGIN

	SET @StartDate = ISNULL(@StartDate, CAST(DATEADD(DAY, -1, GETDATE()) AS date))
	SET @EndDate = ISNULL(@EndDate, CAST(GETDATE() AS date))
	   
	SET @htmlTable = '<table style="border-collapse: collapse;">' +
		'<tr>' +
		'<th style="border: 1px solid black; padding: 8px; background-color: lightgray;">Hour</th>' +
		'<th style="border: 1px solid black; padding: 8px; background-color: lightgray;max-width: 200px;">Exception</th>' +
		'<th style="border: 1px solid black; padding: 8px; background-color: lightgray;">Count</th>' +
		'</tr>';

	SELECT @htmlTable = @htmlTable +
   
		'<tr style="border: 1px solid black; padding: 8px; background-color: ' + CASE WHEN CAST([Hour] AS INT) % 2 = 0 THEN 'white' ELSE 'lightgray' END +        ';">'+
		'<td style="border: 1px solid black; padding: 8px;">' + [Hour] + '</td>' +
		'<td style="border: 1px solid black; padding: 8px;font-size:18px;">' + Exception + '</td>' +
		'<td style="border: 1px solid black; padding: 8px;">' + CAST([Count] AS VARCHAR) + '</td>' +
		'</tr>'
	FROM ( 
		SELECT top 10000 FORMAT(ll.[Date], 'HH') AS [Hour], Exception, COUNT(1) AS [Count]
		FROM [log] ll WITH (NOLOCK)
		WHERE ll.logger LIKE 'CentralSupplierDatabase.Business.SupplierRequest.GetSupplierReportPDF'
			AND ll.Thread = 'Error' 
			AND ll.[Date] >= @StartDate
		GROUP BY FORMAT(ll.[Date], 'HH'), Exception
		ORDER BY FORMAT(ll.[Date], 'HH') DESC 
	) AS result;
	 
	IF ( SELECT  count(1)  FROM [log] ll WITH (NOLOCK) WHERE ll.logger LIKE 'CentralSupplierDatabase.Business.SupplierRequest.GetSupplierReportPDF' AND ll.Thread = 'Error'  AND ll.[Date] >= @StartDate  ) = 0
	BEGIN 
	 SELECT @htmlTable = @htmlTable +  '<tr> <td style="border: 1px solid black; padding: 8px;" colspan="3">No CSD Report Errors Found </td> </tr>' 
	END 

	SET @htmlTable = @htmlTable + '</table>';

	--SELECT @htmlTable AS HtmlTable;

END
GO

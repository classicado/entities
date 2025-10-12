USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SendDailyDatabaseSizeReport]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE    PROCEDURE  [dbo].[SendDailyDatabaseSizeReport]
AS
BEGIN
    DECLARE @tableHTML NVARCHAR(MAX);
    SET @tableHTML = 
        N'<style>
            table { border-collapse: collapse;   font-family: Segoe UI, Arial, sans-serif; }
            th, td { padding: 8px; text-align: left; border: 1px solid #ddd; }
            th { background-color: #333; color: white; }
            tr:nth-child(even) { background-color: #f2f2f2; }
            .heading { font-size: 24px; color: #0078d4; margin-bottom: 20px; }
        </style>
        <div class="heading">Daily Database Size Report</div>
        <table>' +
        N'<tr>
            <th>Database Name</th>
            <th>Size (MB)</th>
            <th>Size (GB)</th>
        </tr>' +
        CAST((
            SELECT 
                td = db.name,
                '',
                td = FORMAT(SUM(CAST(mf.size AS BIGINT) * 8 / 1024), '#,##0'),
                '',
                td = FORMAT(SUM(CAST(mf.size AS BIGINT) * 8 / 1024 / 1024), '#,##0.00')
            FROM sys.databases db
            JOIN sys.master_files mf 
                ON db.database_id = mf.database_id
            GROUP BY db.name
            ORDER BY SUM(CAST(mf.size AS BIGINT) * 8 / 1024 / 1024) DESC
            FOR XML PATH('tr'), ELEMENTS
        ) AS NVARCHAR(MAX)) + 
        N'</table>';

		DECLARE @subject nvarchar(max)
	SET @subject = 'Daily Database Size Report '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm') 
	 

    EXEC msdb.dbo.sp_send_dbmail
        @profile_name = 'DBMail',
        @recipients = 'CSD.Support@treasury.gov.za',
        @subject = @subject,
        @body = @tableHTML,
        @body_format = 'HTML';
END;
GO

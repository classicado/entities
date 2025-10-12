USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[HourlyCSDEntityErrorStatsNotification]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[HourlyCSDEntityErrorStatsNotification]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info csd.info@csd.gov.za '
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    DECLARE @emailRecipients VARCHAR(500) = 'ernel.sithembiso@gmail.com;phumudzo.maphanga@treasury.gov.za';
    
    SELECT @emailRecipients =
        CASE LOWER(@@servername)
            WHEN 'devcsdsqlv1\sql2012' THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
            WHEN 'testcsdsqlv1\sql2012'  THEN 'CSD.Test@treasury.gov.za;CSD.Support@treasury.gov.za'
            WHEN 'uatcsdsqlv1\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'uatcsdsqlv2\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'prodcsdsqlv1\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'prodcsdsqlv2\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'prodcsdsqlv5' THEN 'CSD.Support@treasury.gov.za'
        END;
    
    BEGIN
        DECLARE @xml NVARCHAR(MAX);
        DECLARE @body NVARCHAR(MAX);
        DECLARE @Stats TABLE ([Hour] int, Entity VARCHAR(200), Total INT);

        DECLARE @StartDate DATE  = GETDATE () ;--DATEADD(HOUR, -1, DATEADD(HOUR, DATEDIFF(HOUR, 0, GETDATE()), 0));
        DECLARE @EndDate DATETIME = DATEADD(HOUR, -1, GETDATE());

        WITH cte AS
        (
            SELECT  
                    FORMAT ( l.Date , 'HH') as 'Hour',
                    l.logger AS 'Entity',
                   COUNT(1) AS 'Total'
            FROM [log] l WITH (NOLOCK)
            WHERE l.[Date] >= @StartDate AND l.Thread LIKE '%Error%'
            GROUP BY FORMAT ( l.Date , 'HH') , l.logger 
        )


        INSERT INTO @Stats ( [Hour],Entity, Total)
        SELECT [Hour],[Entity], [Total]
        FROM cte;

        SELECT @xml = CAST((
            SELECT
                           [Hour] as 'td','',
                Entity AS 'td',
                '',
                Total AS 'td'
            FROM @Stats
            WHERE Total > 0
            ORDER BY [Hour] DESC ,Total DESC, Entity ASC
            FOR XML PATH('tr'), ELEMENTS
        ) AS NVARCHAR(MAX))

        DECLARE @DailyTotal INT = (SELECT SUM(Total) FROM @Stats);
        
        INSERT INTO @Stats (Entity, Total)
        VALUES ('Grand Total', @DailyTotal);

        SET @body = '<html><body>
       
            <table border=1>
                <tr>
                                 <th style="text-align: left;">Hour</th>
                    <th style="text-align: left;">Entity</th>
                    <th>Total</th>
                </tr>';

        SET @body = @body + ISNULL(@xml, '') + '<tr><td><b>Grand Total</b></td><td><b>' + CONVERT(VARCHAR(10), @DailyTotal) + '</b></td></tr></table><br><br></body></html>';

        DECLARE @subject NVARCHAR(MAX);
        SET @subject --= --'Houlry errors by entity for ' + FORMAT(DATEADD(HOUR, -1, DATEADD(HOUR, DATEDIFF(HOUR, 0, GETDATE()), 0)), 'HH:00') + ' (' + CAST(@DailyTotal AS VARCHAR(10)) + ')';
                                 = 'Hourly ERRORS by entity for Today '+ FORMAT ( dateadd(day,datediff(day,0,GETDATE()),0) , 'dd-MM-yyyy')  + FORMAT ( GETDATE(), ' hh:mm')
                                 +' Total = (' + CAST(@DailyTotal AS VARCHAR(10)) + ')';
        EXEC msdb.dbo.sp_send_dbmail
            @profile_name = 'DBMail',
            @recipients = @emailRecipients,
            @subject = @subject,
            @body = @body,
            @body_format = 'HTML';
    END;
END;
GO

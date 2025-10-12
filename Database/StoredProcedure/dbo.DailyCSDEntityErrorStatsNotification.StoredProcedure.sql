USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DailyCSDEntityErrorStatsNotification]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ===================================================================================================
-- Author: Sithembiso Chivambo
-- Create date: 15-02-2023
-- Description:
-- ===================================================================================================
CREATE PROCEDURE [dbo].[DailyCSDEntityErrorStatsNotification]
    @email_profile_name VARCHAR(100) = 'CSD Development Mail',
    @From_email_address VARCHAR(100) = 'CSD Info <csd.info@csd.gov.za >'
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    DECLARE @emailRecipients VARCHAR(500) = 'ernel.sithembiso@gmail.com;';
    
    SELECT @emailRecipients =
        CASE LOWER(@@servername)
            WHEN 'devcsdsqlv1\sql2012' THEN 'CSD.Dev@treasury.gov.za;adolf.mapadimeng@treasury.gov.za;'
            WHEN 'testcsdsqlv1\sql2012'	THEN 'CSD.Test@treasury.gov.za;CSD.Support@treasury.gov.za'
            WHEN 'uatcsdsqlv1\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'uatcsdsqlv2\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'prodcsdsqlv1\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'prodcsdsqlv2\sql2012' THEN 'CSD.Support@treasury.gov.za'
            WHEN 'prodcsdsqlv5' THEN 'CSD.Support@treasury.gov.za'
        END;
    
    BEGIN
        DECLARE @xml NVARCHAR(MAX);
        DECLARE @body NVARCHAR(MAX);
        DECLARE @Stats TABLE (Entity VARCHAR(200), Total INT);

        DECLARE @StartDate DATE = DATEADD(DAY, -1, CONVERT(DATE, GETDATE()));
        DECLARE @EndDate DATE = @StartDate;

        WITH cte AS
        (
            SELECT l.logger AS 'Entity',
                   COUNT(1) AS 'Total'
            FROM [log] l WITH (NOLOCK)
            WHERE l.[Date] >= @StartDate AND l.[Date] < DATEADD(DAY, 1, @EndDate)
            GROUP BY l.logger
        )
        INSERT INTO @Stats (Entity, Total)
        SELECT [Entity], [Total]
        FROM cte;

        SELECT @xml = CAST((
            SELECT
                Entity AS 'td',
                '',
                Total AS 'td'
            FROM @Stats
            WHERE Total > 0
            ORDER BY Entity ASC
            FOR XML PATH('tr'), ELEMENTS
        ) AS NVARCHAR(MAX))

		DECLARE @DailyTotal int = (select sum( Total ) from @Stats );
		
		INSERT INTO @Stats (Entity, Total)
        VALUES ('Grand Total', @DailyTotal);

        SET @body = '<html><body>
	
            <table border=1>
                <tr>
                    <th style="text-align: left;">Entity</th>
                    <th>Total</th>
                </tr>';

       SET @body = @body + ISNULL(@xml, '') + '<tr><td><b>Grand Total</b></td><td><b>' + CONVERT(VARCHAR(10), @DailyTotal) + '</b></td></tr></table><br><br></body></html>';

       


        DECLARE @subject NVARCHAR(MAX);
        SET @subject = 'Errors by entity for ' + FORMAT(DATEADD(DAY, -1, GETDATE()), 'dd-MM-yyyy')+ ' (' + CAST(@DailyTotal AS VARCHAR(10)) + ')';


        EXEC msdb.dbo.sp_send_dbmail
            @profile_name = 'DBMail',
            @recipients = @emailRecipients,
            @subject = @subject,
            @body = @body,
            @body_format = 'HTML';
    END;
END;
GO

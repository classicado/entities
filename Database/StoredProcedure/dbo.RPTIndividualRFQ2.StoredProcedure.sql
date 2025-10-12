USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTIndividualRFQ2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Thuli Chamane
-- Create date: 05-05-2015
-- Description:	Selects the detail for the Action Log Report.
-- Usage: EXEC [dbo].[RPTIndividualRFQ] 3227, 265, '2015/08/01', '2020/11/02'  adolf.mapadimeng@treasury.gov.za
-- Usage: EXEC [dbo].[RPTIndividualRFQ] @RFQID = 1313 
---[dbo].[RPTIndividualRFQ2] @RFQ_Number = 'TESTSIZE0004'
---[dbo].[RPTIndividualRFQ2] @RFQ_Number = 'CSD3011Test'
 -- [dbo].[RPTIndividualRFQ2] @RFQ_Number = 'RFQ17MAY2024B'

 --SELECT * FROM RFQ WHERE RFQID = 769
-- =============================================
CREATE     PROCEDURE [dbo].[RPTIndividualRFQ2]  
	 @LoggedUser INT = NULL
	--,@RFQID  INT = NULL
	,@RFQ_Number varchar(50) =NULL
	,@StartDate DATETIME= NULL
	,@EndDate   DATETIME= NULL 
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
  
    DECLARE @EndDateTime DATETIME; 
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	SET @EndDateTime = CAST(@EndDate + N'23:59:59' AS DATETIME); 
	DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number and Deleted = 0 )  -- Newly implimented varibale.....
	DECLARE @CombinedDateEmailSentOnOpen VARCHAR(MAX);

WITH CombinedDate AS (
    SELECT 
        RFQID,
        CONVERT(VARCHAR(20), DateEmailSentOnOpen, 120) AS CombinedDateEmailSentOnOpen
    FROM LinkSupplierRFQ
    WHERE RFQID = @RFQID

    UNION

    SELECT 
        RFQID,
        CONVERT(VARCHAR(20), ResendInvitationLastDateTime, 120) AS CombinedDateEmailSentOnOpen
    FROM RFQLog
    WHERE RFQID = @RFQID
)

SELECT 
    l.[LinkSupplierRFQID],
    l.[RFQID],
    l.[MasterSupplierIdentificationID],
    l.[MDSupplierRFQStatusID],
    l.[EmailAddress], 
    l.[CreatedUserID],
    cd.CombinedDateEmailSentOnOpen As DateEmailSentOnOpen, -- Now from CTE
    l.[EditUserID],
    l.[EditDate],
    l.[Deleted],
    l.[Awarded],
    l.[ResponseReceived],

    (CASE 
        WHEN l.ReasonForNoResponseID > 0 THEN CONCAT('Not responding - ', r.Reason)
        WHEN l.RespondToThisRFQ = 1 THEN 'Intend to respond'
        WHEN l.Viewed = 1 THEN 'Viewed' 
        WHEN l.DateEmailSentOnOpen IS NOT NULL AND l.Viewed IS NULL AND l.RespondToThisRFQ IS NULL AND l.ReasonForNoResponseID IS NULL THEN 'Invited'
        ELSE 
            (CASE 
                WHEN q.MDRFQStatusID = 2 THEN ''
                WHEN q.MDRFQStatusID = 8 THEN ''
                ELSE 'No bid office email found'
            END)
    END) AS 'ReasonForNotResponding',

    s.Name AS 'SupplierRFQStatus',

    (CASE 
        WHEN s.EventCode = 'SUPPLIER_RFQ_VIEWED' THEN CONVERT(VARCHAR, l.[EditDate], 20)
        ELSE ''
    END) AS 'ViewDate',

    msi.SupplierNumber,
    msd.TradingName,
    msd.LegalName
FROM [LinkSupplierRFQ] l
	INNER JOIN MDSupplierRFQStatus s ON s.MDSupplierRFQStatusID = l.MDSupplierRFQStatusID 
	INNER JOIN MasterSupplierIdentification msi ON msi.MasterSupplierIdentificationID = l.MasterSupplierIdentificationID
	INNER JOIN MasterSupplierDetail msd ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
	LEFT JOIN MDMyRFQNoResponseReason r ON r.ReasonID = l.ReasonForNoResponseID
	INNER JOIN ContactDetails c ON c.UserID = l.EditUserID 
	INNER JOIN RFQ q ON q.RFQID = l.RFQID
	LEFT JOIN CombinedDate cd ON cd.RFQID = l.RFQID  -- Join the CTE for the date
WHERE l.RFQID = @RFQID  AND l.IsDeleted !=1 AND (l.UnInvited = 0 OR l.UnInvited IS NULL)
	ORDER BY l.[LinkSupplierRFQID] DESC 
END
GO

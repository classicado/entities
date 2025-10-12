USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTIndividualRFQ]    Script Date: 2025-10-12 12:09:44 PM ******/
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
---[dbo].[RPTIndividualRFQ] @RFQID = 769


-- =============================================
CREATE PROCEDURE [dbo].[RPTIndividualRFQ]  
	 @LoggedUser INT = NULL
	,@RFQID  INT = NULL
	,@StartDate DATETIME= NULL
	,@EndDate   DATETIME= NULL 
AS
BEGIN
	SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
  
    DECLARE @EndDateTime DATETIME; 
	DECLARE @UserGuidID UNIQUEIDENTIFIER;
	SET @EndDateTime = CAST(@EndDate + N'23:59:59' AS DATETIME); 
	DECLARE @CombinedDateEmailSentOnOpen VARCHAR(MAX);
SELECT @CombinedDateEmailSentOnOpen = STRING_AGG(CombinedDateEmailSentOnOpen, ', ')
FROM (
    SELECT CombinedDateEmailSentOnOpen
    FROM (
        SELECT CONVERT(VARCHAR(20), DateEmailSentOnOpen, 120) AS CombinedDateEmailSentOnOpen
        FROM LinkSupplierRFQ
        WHERE RFQID = @RFQID

        UNION

        SELECT CONVERT(VARCHAR(20), ResendInvitationLastDateTime, 120) AS CombinedDateEmailSentOnOpen
        FROM RFQLog
        WHERE RFQID = @RFQID
    ) AS DateEmailSentOnOpen
) AS CombinedDateEmailSentOnOpen;


	 
		SELECT
        l.[LinkSupplierRFQID],
        l.[RFQID],
        l.[MasterSupplierIdentificationID],
        l.[MDSupplierRFQStatusID],
    	l.[EmailAddress], 
        l.[CreatedUserID],
        --convert(varchar, l.[DateEmailSentOnOpen], 20) as 'DateEmailSentOnOpen',
		
	@CombinedDateEmailSentOnOpen AS 'DateEmailSentOnOpen',
        l.[EditUserID],
        l.[EditDate],
        l.[Deleted],
		l.[Awarded],
		l.[ResponseReceived],

		( Case 
			when l.ReasonForNoResponseID > 0 then CONCAT('Not responding - ',r.Reason)
			when l.RespondToThisRFQ = 1  then 'Intend to respond'
			when l.Viewed = 1  then 'Viewed' 
			when l.DateEmailSentOnOpen is not null and l.Viewed is null and l.RespondToThisRFQ is null and l.ReasonForNoResponseID is null then 'Invited'
			ELSE ( CASE 
			WHen q.MDRFQStatusID = 2 THEN ''
			WHen q.MDRFQStatusID = 8 THEN ''
			ELSE 'No bid office email found'
			END )
		   END
		) as 'ReasonForNotResponding', --l.[ReasonForNotResponding],
		s.Name as 'SupplierRFQStatus',
		
		(CASE 
			WHEN s.EventCode = 'SUPPLIER_RFQ_VIEWED' THEN  convert(varchar, l.[EditDate], 20)
			--WHEN s.EventCode = 'SUPPLIER_RFQ_VIEWED' THEN convert(varchar, l.[EditDate], 20)
			ELSE ''
		END) as 'ViewDate',

		msi.SupplierNumber,
		msd.TradingName,
		msd.LegalName
	FROM
        [LinkSupplierRFQ] l 
		INNER JOIN MDSupplierRFQStatus s on s.MDSupplierRFQStatusID = l.MDSupplierRFQStatusID 
		INNER JOIN MasterSupplierIdentification msi on msi.MasterSupplierIdentificationID = l.MasterSupplierIdentificationID
		INNER JOIN MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
		LEFT JOIN MDMyRFQNoResponseReason r on r.ReasonID = l.ReasonForNoResponseID
	    inner join ContactDetails c on c.UserID = l.EditUserID 
		INNER JOIN RFQ q ON q.RFQID = l.RFQID
	 WHERE
		l.RFQID = @RFQID  
		AND (l.UnInvited = 0 OR l.UnInvited IS NULL)
	ORDER BY
		l.[LinkSupplierRFQID] DESC 
	  
END
GO

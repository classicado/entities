USE [CentralSupplierMaster_Prod]
GO
/****** Object:  View [dbo].[vAllRFQs]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   VIEW [dbo].[vAllRFQs]
AS
SELECT 
    r.RFQID,
	GT.NAME [OrganOfState],
    format (r.CreatedDate, 'yyyy-MM-dd') as [RFQ CreatedDate],
    r.OOsRFQCode,
    r.Title,
   -- SS.SupplierCommodity AS SupplierCommodity,
    cd.Email AS [Created By],
   -- r.CreatedDate [RFQ CreatedDate],
   -- ca.Name [Authoriser Name],
   -- ca.Email [Authoriser Email],
   -- wf.GroupName AS [WorkFlow Group],
   r.StartDate [Publish Date],
    r.ClosingDate [Closing Date],
   r.ValidityDate [Validity Date],
    CONCAT(DATEDIFF(day, r.ClosingDate, r.ValidityDate), ' day(s)') AS [ValidityPeriod],
    CASE WHEN r.ValidityDate < GETDATE() THEN 'Yes' ELSE 'No' END AS [Validity Expired],
    rs.Name [RFQ Status],

   -- (SELECT COUNT(1) FROM LinkSupplierRFQ l WHERE l.RFQID = r.RFQID AND l.Handpicked = 1) AS [Suppliers Added],
   -- (SELECT COUNT(1) FROM LinkSupplierRFQ l WHERE l.RFQID = r.RFQID AND l.UnInvited = 1) AS [Suppliers Removed],
    (SELECT COUNT(1) FROM LinkSupplierRFQ l WHERE l.RFQID = r.RFQID) AS [Suppliers Invited],
    (SELECT COUNT(1) FROM LinkSupplierRFQ l WHERE l.RFQID = r.RFQID AND l.ResponseReceived = 1) AS [Suppliers Responded],

   -- CASE WHEN ls.Handpicked = 1 THEN 'Supplier Added'
   --      WHEN ls.UnInvited = 1 THEN 'Supplier Removed'
		 --ELSE 'No Supplier Added or Removed'
   -- END AS [Supplier Added or Removed],

   -- ls.SupplierNumber,
   -- ls.LegalName,
   -- sm.Name AS [Reason for Adding],
   -- rsm.Name AS [Reason for Removing],
   -- CASE WHEN ls.Awarded = 1 THEN 'Yes' ELSE 'No' END AS [Supplier Awarded],

    CASE WHEN rl.MaxClosingDate > rl.MinClosingDate THEN 'Yes' ELSE 'No' END AS [Closing Date Extended]

FROM rfq r
--INNER JOIN SupplierSearchRFQQueryParameters SS 
--    ON SS.RFQID = r.RFQID
INNER JOIN MDGOVERNMENTTYPE GT ON GT.GOVERNMENTtyPEID = R.OOSPublisherID
INNER JOIN contactdetails cd 
    ON cd.UserID = r.RFQDistributorUserID
--left JOIN contactdetails ca 
--    ON ca.UserID = r.AuthorisedBy
--LEFT JOIN LinkSupplierRFQ ls 
--    ON ls.RFQID = r.RFQID 
--   AND (ls.Handpicked = 1 OR ls.UnInvited = 1)   -- ? only added/removed suppliers
--LEFT JOIN MDRFQRemoveSupplierMotivation rsm 
--    ON rsm.MDRFQRemoveSupplierMotivationID = ls.MDRFQRemoveSupplierMotivationID
--LEFT JOIN MDRFQIncludeSupplierMotivation sm 
--    ON sm.MDRFQIncludeSupplierMotivationID = ls.MDRFQIncludeSupplierMotivationID
--LEFT JOIN LinkRFQWorkflowGroup lwg 
--    ON lwg.RFQID = r.RFQID
--INNER JOIN workflowgroup wf 
--    ON wf.WorkflowGroupId = lwg.WorkflowGroupId
LEFT JOIN (
    SELECT RFQID, MIN(ClosingDate) AS MinClosingDate, MAX(ClosingDate) AS MaxClosingDate
    FROM RFQLog
    GROUP BY RFQID
) rl 
    ON rl.RFQID = r.RFQID
INNER JOIN MDRFQStatus rs 
    ON rs.MDRFQStatusID = r.MDRFQStatusID
WHERE  r.Deleted = 0;
GO

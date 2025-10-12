USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTRFQ]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE     PROCEDURE [dbo].[RPTRFQ]
    @StartDate DATE = NULL, 
    @EndDate DATE = NULL,
    @UserID INT,
    @CreateDateFrom DATE = NULL,
    @CreateDateTO DATE = NULL,
    @CreatedBy VARCHAR(50) = NULL,
    @RFQStatus VARCHAR(50) = NULL,
    @DelivertAddress VARCHAR(50) = '',
    @SupplierCommodity VARCHAR(100) = '',
    @OoSIds VARCHAR(MAX),
    @QuotationsReceived VARCHAR(50) = NULL,
    @AwardedValue VARCHAR(50) = NULL,
    @WorkflowGroup VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    -- Create a temp table for Organ Of State User
    SELECT OrganOfStateID, UserID, RoleID, OoSEmailMismatchReasonID, OoSEmailMismatchReason 
    INTO #LinkOrganOfStateUser
    FROM MultiLinkOrganOfStateUser 
    WHERE UserID = @UserID
    UNION
    SELECT DISTINCT OrganOfStateID, UserID, RoleID, OoSEmailMismatchReasonID, OoSEmailMismatchReason 
    FROM [LinkOrganOfStateUser] 
    WHERE UserID = @UserID;

    DECLARE @EndDateTime DATETIME;
    DECLARE @UserGuidID UNIQUEIDENTIFIER;

    SELECT
        SS.SupplierCommodity AS SupplierCommodity,
        r.[RFQID], 
        r.[Deleted], 
        r.OOSPublisherID,
        r.OOsRFQCode,
        r.CSDRFQCode,
        r.Title,
        SS.SupplierLocation AS DeliveryAddress,
        r.RFQDistributorUserID,
        r.GeneralInformation,
        CONVERT(VARCHAR, r.StartDate, 20) AS 'StartDate',
        CONVERT(VARCHAR, r.ClosingDate, 20) AS 'ClosingDate',
        CONVERT(VARCHAR, r.CreatedDate, 20) AS 'CreatedDate',
        CONVERT(VARCHAR, r.AuthorisedDate, 20) AS 'AuthorisedDate',
        g.Name AS 'OOSname',
        c.Name AS 'DistributorName',
        c.Surname AS 'DistributorSurname',
        c.CellphoneNumber AS 'DistributorCellphoneNumber',
        c.Email AS 'DistributorEmail',
        WG.GroupName AS 'WorkflowGroupName',
        RS.Name,
        (SELECT COUNT(*) FROM LinkSupplierRFQ f WHERE f.RFQID = r.RFQID) AS 'InvitedSuppliersCount',
        CONVERT(VARCHAR, r.ValidityDate, 23) AS 'ValidityDate',
        CONCAT(DATEDIFF(day, r.ClosingDate, r.ValidityDate), ' day(s)') AS 'ValidityPeriod',
        (SELECT TOP 1 Email FROM ContactDetails WHERE UserID = r.AuthorisedBy) AS AuthorisedBy,
        (select count(ISNULL(g.MDRFQItemDetailQuotationStatusID,0)) FROM LinkSupplierRFQ g where g.MDRFQItemDetailQuotationStatusID = 2 and g.RFQID = r.RFQID ) as QutationsReceived,
         (select SUM(COALESCE(PriceQuoted,0)) from LinkSupplierRFQ L WHERE L.RFQID = r.RFQID AND L.AWARDED = 1) AS 'AwardedValue'
    FROM [RFQ] r 
    INNER JOIN SupplierSearchRFQQueryParameters SS ON SS.RFQID = r.RFQID
    INNER JOIN MDGovernmentType g ON g.GovernmentTypeID = r.OOSPublisherID
    LEFT JOIN ContactDetails c ON c.UserID = r.RFQDistributorUserID
    INNER JOIN MDRFQStatus RS ON RS.MDRFQStatusID = r.MDRFQStatusID

    LEFT JOIN LinkRFQWorkflowGroup ll ON ll.RFQID = r.RFQID
	LEFT JOIN WorkflowGroup WG ON WG.WorkflowGroupId = ll.WorkflowGroupId

     WHERE 
        (
            (SELECT COUNT(*)
             FROM UserRole UR
             INNER JOIN LinkUserRole LR ON UR.RoleID = LR.RoleID
             WHERE LR.UserID = CONVERT(INT, @UserID)
             AND (UR.EventCode = 'ROLE_ORGANSOS_ETHICS_REPORTING'
                  OR UR.EventCode = 'ROLE_ORGANSOS_REPORTING')) > 0
            OR
            r.OOSPublisherID IN (SELECT l.OrganOfStateID
                                 FROM [#LinkOrganOfStateUser] l
                                 INNER JOIN MDGovernmentType t ON t.GovernmentTypeID = l.OrganOfStateID
                                 INNER JOIN [#LinkOrganOfStateUser] AllUsers ON AllUsers.OrganOfStateID = l.OrganOfStateID
                                 WHERE l.UserID = CONVERT(INT, @UserID) AND r.Deleted = 0)
        )
    AND (r.OOSPublisherID IN (SELECT [VALUE] FROM [dbo].[SPLIT_DELIMITED_STRING] (@OoSIds, ',')) 
         OR @OoSIds IS NULL OR @OoSIds = '')
    AND (SS.SupplierLocation LIKE '%' + @DelivertAddress + '%' OR @DelivertAddress = '')
    AND (SS.SupplierCommodity LIKE '%' + @SupplierCommodity + '%' OR @SupplierCommodity = '')
    AND (
        (
            CONVERT(DATE, r.CreatedDate, 103) >= CONVERT(DATE, @CreateDateFrom, 103)
            AND CONVERT(DATE, r.CreatedDate, 103) <= CONVERT(DATE, @CreateDateTO, 103)
        ) 
        OR COALESCE(@CreateDateFrom, @CreateDateTO) IS NULL
    )
    AND r.Deleted = 0
    ---- Filter based on AwardedValue
    AND (
        
        (@QuotationsReceived = 'Any number') 

        OR (
            @QuotationsReceived = '3 or less' 
            AND (SELECT COUNT(ISNULL(g.MDRFQItemDetailQuotationStatusID, 0)) 
                 FROM LinkSupplierRFQ g 
                 WHERE g.MDRFQItemDetailQuotationStatusID = 2 
                 AND g.RFQID = r.RFQID) <= 3
        )
        OR (
            @QuotationsReceived = '2 or less' 
            AND (SELECT COUNT(ISNULL(g.MDRFQItemDetailQuotationStatusID, 0)) 
                 FROM LinkSupplierRFQ g 
                 WHERE g.MDRFQItemDetailQuotationStatusID = 2 
                 AND g.RFQID = r.RFQID) <= 2
        )
        OR (
            @QuotationsReceived = '1' 
            AND (SELECT COUNT(ISNULL(g.MDRFQItemDetailQuotationStatusID, 0)) 
                 FROM LinkSupplierRFQ g 
                 WHERE g.MDRFQItemDetailQuotationStatusID = 2 
                 AND g.RFQID = r.RFQID) = 1
        )

    )
    ---- Filter based on AwardedValue
      AND ( 
       (@AwardedValue = 'R1 million or less') 

    OR (@AwardedValue = 'R500,000 or less'   
        AND   (
                ((SELECT SUM(COALESCE(PriceQuoted,0)) 
                  FROM LinkSupplierRFQ L 
                  WHERE L.RFQID = r.RFQID AND L.AWARDED = 1) <= 500000)
                OR  
                ((SELECT SUM(COALESCE(L.PriceQuoted,0)) 
                  FROM LinkSupplierRFQ L 
                  WHERE L.RFQID = r.RFQID AND L.AWARDED = 1) IS NULL)
            )
       )

    OR (@AwardedValue = 'R30,000 or less'    
        AND   (
                ((SELECT SUM(COALESCE(PriceQuoted,0)) 
                  FROM LinkSupplierRFQ L 
                  WHERE L.RFQID = r.RFQID AND L.AWARDED = 1) <= 30000)
                OR 
                ((SELECT SUM(COALESCE(L.PriceQuoted,0)) 
                  FROM LinkSupplierRFQ L 
                  WHERE L.RFQID = r.RFQID AND L.AWARDED = 1) IS NULL)
            )
       )

    -- Ensure that @AwardedValue is always included when it is NULL or empty (not integer checks)
    OR (@AwardedValue IS NULL OR LTRIM(RTRIM(@AwardedValue)) = '') 
   
    -- Include cases where the total awarded price is 0
    OR ((SELECT SUM(COALESCE(PriceQuoted,0)) 
         FROM LinkSupplierRFQ L 
         WHERE L.RFQID = r.RFQID AND L.AWARDED = 1) = 0)  
)
	AND (@CreatedBy IS NULL OR c.Email = @CreatedBy)
	AND (@RFQStatus is null or   RS.Name = @RFQStatus )

    /*
  -- Filter based on WorkflowGroup if applicable and user membership
AND (
    (ISNULL(@WorkflowGroup, '') = '' AND (WG.GroupName IS NULL OR WG.GroupName = ''))
    OR
    (ISNULL(@WorkflowGroup, '') <> '' AND EXISTS (
        SELECT 1
        FROM dbo.FnSplit(@WorkflowGroup, ',') AS paramWG
        WHERE WG.WorkflowGroupId = TRY_CAST(paramWG.Value AS INT)
    ))
)
*/

AND (
    ISNULL(@WorkflowGroup, '') = ''
    OR @WorkflowGroup = '0'
    OR EXISTS (
        SELECT 1
        FROM dbo.FnSplit(@WorkflowGroup, ',') AS paramWG
        WHERE WG.WorkflowGroupId = TRY_CAST(paramWG.Value AS INT)
    )
)



    ORDER BY [RFQID] DESC;
END;
GO

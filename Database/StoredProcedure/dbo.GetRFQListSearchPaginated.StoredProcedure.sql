USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQListSearchPaginated]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetRFQListSearchPaginated]
(
    @SearchValue           VARCHAR(500),
    @MDGovernmentTypeID    INT,
    @LoggedInUserID        INT = NULL,
    @StatusID              INT = NULL,
    @ClosedRFQ             INT = NULL,
    @AuthoriserStatus      VARCHAR(500) = '',
    @UserId                INT = NULL,
    @PageNumber            INT = 1,    -- New parameter for the page number
    @PageSize              INT = 15    -- New parameter for the page size

)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @workflowIds         VARCHAR(500) = '';
    DECLARE @RolesIds            VARCHAR(600) = '';
    DECLARE @OrganOfStateIds     VARCHAR(200) = '';
    DECLARE @wk                  VARCHAR(500);
    DECLARE @IsUserIntheWorkFlowGroup BIT = 0;
    DECLARE @AuthoriserStatusID  INT;
	DECLARE @DoesUserHaveEscalatorRole BIT = 0;

    -- Fetch WorkflowIds
    SELECT @workflowIds = (
        SELECT CONVERT(VARCHAR(200), ISNULL(b.WorkflowGroupId, '')) + ','
        FROM LinkOrganOfStateRoleWorkflowGroup a
        INNER JOIN WorkflowGroup b ON a.WorkflowGroupId = b.WorkflowGroupId
        INNER JOIN UserRole ur ON ur.RoleID = a.RoleId
        WHERE a.UserId = @UserID
          AND a.OrganOfStateId = @MDGovernmentTypeID
          AND ur.EventCode IN ('ROLE_OOS_RFQ_DISTRIBUTOR', 'ROLE_OOS_RFQ_AUTHORISER','OOS_RFQ_OVERVIEW_ESCALATION')
        FOR XML PATH('')
    );

    -- Get RolesIds
    SELECT @RolesIds = (
        SELECT RolesIds + ','
        FROM WorkflowGroup
        WHERE WorkflowGroupId IN (SELECT DISTINCT value FROM SPLIT_DELIMITED_STRING(@workflowIds, ','))
        FOR XML PATH('')
    );

    -- Get OrganOfStateIds
    SELECT @OrganOfStateIds = (
        SELECT CONVERT(VARCHAR(10), LOSU.OrganOfStateID) + ','
        FROM [User] U WITH (NOLOCK)
        INNER JOIN ContactDetails C WITH (NOLOCK) ON U.UserID = C.UserID
        LEFT JOIN LinkOrganOfStateUser LOSU ON LOSU.UserID = U.UserID
        LEFT JOIN MDGovernmentType A ON A.GovernmentTypeID = LOSU.OrganOfStateID
        WHERE U.UserID = @UserId AND U.IsActive = 1
        FOR XML PATH('')
    );

    SET @wk = @workflowIds;

    -- Check if user is RFQ Distributor or Authoriser or Overview
    IF LEN(REPLACE(@wk, ',', '')) > 0
    BEGIN
        IF EXISTS (
            SELECT TOP 1 *
            FROM UserRole
            WHERE RoleID IN (SELECT value FROM SPLIT_DELIMITED_STRING(@RolesIds, ','))
              AND EventCode IN ('ROLE_OOS_RFQ_DISTRIBUTOR', 'ROLE_OOS_RFQ_AUTHORISER','OOS_RFQ_OVERVIEW_ESCALATION')
        )
        BEGIN
            SET @IsUserIntheWorkFlowGroup = 1;
        END
    END

	-- Check if user is has Escalator Role
   
        IF EXISTS (
            SELECT TOP 1 *
            FROM UserRole
            WHERE RoleID IN (SELECT value FROM SPLIT_DELIMITED_STRING(@RolesIds, ','))
              AND EventCode IN ('OOS_RFQ_OVERVIEW_ESCALATION')
        )
        BEGIN
            SET @DoesUserHaveEscalatorRole = 1;
        END
    

    -- Check if AuthoriserStatus parameter is valid
    SELECT @AuthoriserStatusID = MDRFQAuthoriserStatusID
    FROM MDRFQAuthoriserStatus
    WHERE [Name] = @AuthoriserStatus;

    ;WITH RFQBase AS
    (
        SELECT DISTINCT
            r.RFQID,
            r.OOSPublisherID,
            r.OOsRFQCode,
            r.CSDRFQCode,
            r.Title,
            r.RFQDistributorUserID,
            r.GeneralInformation,
            r.StartDate,
            r.ClosingDate,
            r.CreatedUserID,
            r.CreatedDate,
            r.EditUserID,
            r.EditDate,
            r.Deleted,
            r.EnquiryEmail,
            r.ValidityDate,
            r.AwardDate,
            r.DateForClarification,
            (SELECT COUNT(*) 
             FROM LinkSupplierRFQ f 
             WHERE f.RFQID = r.RFQID 
               AND (f.UnInvited = 0 OR f.UnInvited IS NULL)) AS InvitedSuppliersCount,
            (SELECT COUNT(*) 
             FROM LinkSupplierRFQ v 
             WHERE v.RFQID = r.RFQID 
               AND v.Viewed = 'true' 
               AND (v.UnInvited = 0 OR v.UnInvited IS NULL)) AS ViewdInvitations,
            (SELECT COUNT(*) 
             FROM LinkSupplierRFQ x 
             WHERE x.RFQID = r.RFQID 
               AND x.RespondToThisRFQ = 1 
               AND (x.UnInvited = 0 OR x.UnInvited IS NULL)) AS RespondToThisRFQ,
            s.MDRFQStatusID,
            s.Name AS Status,
            (SELECT CONCAT(c.Name, ' ', c.Surname) 
             FROM ContactDetails c 
             WHERE c.UserID = r.RFQDistributorUserID) AS RFQDistributor,
            r.MDRFQAuthoriserStatusID,
            a.Name AS AuthoriserStatus,
            (SELECT COUNT(ISNULL(g.MDRFQItemDetailQuotationStatusID,0)) 
             FROM LinkSupplierRFQ g 
             WHERE g.MDRFQItemDetailQuotationStatusID = 2 
               AND g.RFQID = r.RFQID ) AS SubmittedCount,
            r.PreferentialPointsID,
            (SELECT COUNT(rc.RFQCommunicationQuestionId) 
             FROM [dbo].[RFQCommunicationQuestion] rc 
             WHERE rc.RFQId = r.RFQID 
               AND rc.MDRFQCommunicationId IS NULL) AS RFQNotification,
            ISNULL(r.ResendInvitationCounter,0) AS ResendInvitationCounter,
            ISNULL(r.ResendInvitationLastDateTime,'1900-01-01') AS ResendInvitationLastDateTime,
            3 AS MaximumRFQInvitationResends,
            l.WorkflowGroupId
        FROM RFQ r
        LEFT JOIN LinkRFQWorkflowGroup l ON l.RFQID = r.RFQID
        LEFT JOIN MDRFQStatus s ON s.MDRFQStatusID = r.MDRFQStatusID
        LEFT JOIN MDRFQAuthoriserStatus a ON a.MDRFQAuthoriserStatusID = r.MDRFQAuthoriserStatusID
        WHERE r.Deleted = 0
          AND r.OOSPublisherID = @MDGovernmentTypeID
          AND (@SearchValue = '' OR OOsRFQCode LIKE '%' + @SearchValue + '%')
          AND (@StatusID IS NULL OR s.MDRFQStatusID = @StatusID OR a.MDRFQAuthoriserStatusID = @AuthoriserStatusID)
          AND (@ClosedRFQ IS NULL OR s.MDRFQStatusID = @ClosedRFQ)
		  --AND (@AuthoriserStatusID IS NULL OR @DoesUserHaveEscalatorRole = 0 OR (@DoesUserHaveEscalatorRole = 1 AND s.MDRFQStatusID in (1,2,5))) -- If is escalator role restrict to closed
    )

    SELECT *
    FROM RFQBase
    WHERE
        -- Condition to ensure correct workflow / role filtering
        (
            (
                @IsUserIntheWorkFlowGroup = 1
                AND LEN(REPLACE(@wk, ',', '')) > 0
                AND WorkflowGroupId IN (SELECT value FROM SPLIT_DELIMITED_STRING(@workflowIds, ','))
				AND (
                    @LoggedInUserID IS NULL 
                    OR RFQDistributorUserID = @LoggedInUserID 
                ) 
            )
            OR
            (
                @IsUserIntheWorkFlowGroup = 0
                AND (
                    @LoggedInUserID IS NULL 
                    OR RFQDistributorUserID = @LoggedInUserID 
                )
            )

	
     )
        AND
        (
            -- Handling AuthoriserStatus conditions
            -- If @StatusID is null, we included it above. Otherwise check AuthoriserStatus logic:
            (@StatusID IS NULL)
            OR (@AuthoriserStatusID IS NULL AND MDRFQAuthoriserStatusID IS NULL)
            OR (@AuthoriserStatus = '' OR AuthoriserStatus = @AuthoriserStatus)
			
        )
	
    ORDER BY
        RFQID DESC
    OFFSET ((@PageNumber - 1) * @PageSize) ROWS
    FETCH NEXT @PageSize ROWS ONLY;
    
END
GO

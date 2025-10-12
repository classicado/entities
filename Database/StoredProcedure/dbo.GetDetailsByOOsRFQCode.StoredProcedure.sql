USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetDetailsByOOsRFQCode]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetDetailsByOOsRFQCode]
(
    @OOsRFQCode varchar(120)
)
AS
BEGIN
	SET NOCOUNT ON;

	select TOP 1
        r.[RFQID],
        r.[OOSPublisherID],
        r.[OOsRFQCode],
        r.[CSDRFQCode],
        r.[Title],
        r.[RFQDistributorUserID],
        r.[GeneralInformation],
        r.[StartDate],
        r.[ClosingDate],
        r.[ValidityDate],
        r.[CreatedUserID],
        r.[CreatedDate],
        r.[EditUserID],
        ISNULL(
            (SELECT TOP 1 MAX(l.EditDate)
             FROM [RFQLog] l 
             INNER JOIN ContactDetails cd ON cd.UserID = l.EditUserID 
             WHERE l.RFQID = r.RFQID), '1900/01/01') AS 'EditDate',
        r.[Deleted],
        r.[EnquiryEmail],
        r.[MDRFQCancellationReasonID],
        r.[MDRFQStatusID],
        r.[PreferentialPointsID],
        (SELECT COUNT(*) FROM LinkSupplierRFQ f WHERE f.RFQID = r.RFQID AND (f.UnInvited = 0 OR f.UnInvited IS NULL)) AS 'InvitedSuppliersCount',

        c.Name AS 'DistributorName',
        c.Surname AS 'DistributorSurname',
        c.CellphoneNumber AS 'DistributorCellphoneNumber',
        c.Email AS 'DistributorEmail',
        d.Name AS 'OOSPublisher',
        cc.Name AS 'EditUserDistributorName',
        cc.Surname AS 'EditUserDistributorSurname',
        CONCAT(cc.Name, ' ', cc.Surname) AS EditUser,
        (SELECT TOP 1 cdd.Email
         FROM [RFQLog] l
         INNER JOIN ContactDetails cdd ON cdd.UserID = l.EditUserID 
         WHERE l.RFQID = r.RFQID
         ORDER BY l.[EditDate] DESC) AS 'EditUserDistributorEmail',

        CASE 
            WHEN (s.EventCode = 'Status_Awarded' OR s.EventCode = 'Status_NotAwarded') AND r.MDRFQAuthoriserStatusID IS NOT NULL THEN s.Name
            WHEN (s.EventCode = 'Status_Awarded' OR s.EventCode = 'Status_NotAwarded') AND r.MDRFQAuthoriserStatusID IS NULL THEN s.Name
            WHEN s.EventCode = 'Status_Cancelled' AND r.MDRFQAuthoriserStatusID IS NULL THEN (SELECT [Name] FROM MDRFQStatus WHERE EventCode = 'Status_Cancelled')
            WHEN s.EventCode = 'Status_Cancelled' AND r.MDRFQAuthoriserStatusID IS NOT NULL THEN s.Name
            ELSE s.Name
        END AS 'Status',

        cr.Name AS 'CancellationReason',
        au.Name AS 'MDRFQAuthoriserStatusName',
        r.MDRFQItemDetailQuotationStatusID,
		r.DateForClarification,
        r.MDRFQAuthoriserStatusID,
        r.IsThereBriefingSession,
        r.IsBriefingSessionCompulsory,
        r.BriefingSessionDateTime,
        r.BriefingSessionVenueLink,
        r.ResendInvitationCounter,
        r.ResendInvitationFirstDateTime,
        r.ResendInvitationLastDateTime,
        r.ResendInvitationCreatedFirstByUserID,
        r.ResendInvitationCreatedLastByUserID,
        3 AS MaximumRFQInvitationResends,

        -- Point-based fields from RFQPoints
        rp.[RFQPointID],
        rp.[People],
        rp.[BlackPeople],
        rp.[Youth],
        rp.[BlackYouth],
        rp.[Women],
        rp.[BlackWomen],
        rp.[Disabled],
        rp.[BlackDisabled],
        rp.[MilitaryVeterans],
        rp.[BlackMilitaryVeterans],
        rp.[Cooperatives],
        rp.[BlackCooperatives],
        rp.[RuralAreasOrTownships],
        rp.[BlackRuralAreasOrTownships],
        rp.[Other],
        rp.[BlackOther],
        rp.[EME],
        rp.[QSE],
        rp.[TotalPoints],
        rc.[FunctionalityEvaluationRequired],
        rc.[MinimumThresholdScore],
        rc.[MaximumScore],
		rp.[ProcurementGoal],

		      -- Criteria entry fields
        -- Criteria entry fields (from RFQCriteriaEntry)
        rce.[Description] ,
        rce.[Value] ,

        -- Functionality evaluation fields
        rc.[CriteriaID],
        rc.[CriteriaDescription],

        rc.[Weight],


        -- Attachment fields
        ra.[AttachmentID],
        ra.[Heading] AS AttachmentHeading,
        ra.[Content] AS AttachmentContent,

        -- Goal fields
        rg.[GoalID],
        rg.[Description] AS GoalDescription,
        rg.[Points] AS GoalPoints

	FROM
        [RFQ] r 
        LEFT JOIN ContactDetails c ON c.UserID = r.RFQDistributorUserID
        LEFT JOIN ContactDetails cc ON cc.UserID = r.EditUserID
        LEFT JOIN MDRFQStatus s ON s.MDRFQStatusID = r.MDRFQStatusID
        LEFT JOIN MDRFQCancellationReasons cr ON cr.MDRFQCancellationReasonID = r.MDRFQCancellationReasonID
        INNER JOIN MDGovernmentType d ON r.[OOSPublisherID] = d.[GovernmentTypeID]
        LEFT JOIN MDRFQAuthoriserStatus au ON au.MDRFQAuthoriserStatusID = r.MDRFQAuthoriserStatusID
        LEFT JOIN RFQPoints rp ON rp.RFQID = r.RFQID
        LEFT JOIN RFQCriteria rc ON rc.RFQID = r.RFQID
		LEFT JOIN RFQCriteriaEntry rce ON rce.RFQID = r.RFQID 
        LEFT JOIN RFQCriteriaAttachments ra ON ra.RFQID = r.RFQID
        LEFT JOIN RFQGoals rg ON rg.RFQID = r.RFQID
	WHERE
        r.OOsRFQCode = @OOsRFQCode;
END
GO

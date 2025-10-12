USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQDetailsByCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[GetRFQDetailsByCode]
(
    @CSDRFQCode uniqueidentifier
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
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
		r.[DateForClarification],
        r.[CreatedUserID],
        r.[CreatedDate],
        r.[EditUserID],
		r.[IsOpen],
		r.[FunctionalityEvaluationRequired],
		r.[MinimumThresholdScore],
		r.[MaximumScore],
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
		r.AuthorisedBy,
		r.AuthorisedDate,
        r.MDRFQItemDetailQuotationStatusID,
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
		rp.[GE],
        rp.[TotalPoints],
        
		rp.[ProcurementGoal],
		rfc.[Comment],

		
		
	  (SELECT COUNT(*) FROM RFQQuotationFile q WHERE q.RFQID = r.RFQID) AS 'QuotationsReceivedCount',
    CASE 
        WHEN (SELECT COUNT(*) FROM LinkSupplierRFQ f WHERE f.RFQID = r.RFQID) = 0 THEN 0
        ELSE (SELECT COUNT(*) FROM RFQQuotationFile q WHERE q.RFQID = r.RFQID) * 100 
             / (SELECT COUNT(*) FROM LinkSupplierRFQ f WHERE f.RFQID = r.RFQID)
    END AS 'QuotationsReceivedPercentage'

	FROM
        [RFQ] r 
        LEFT JOIN ContactDetails c ON c.UserID = r.RFQDistributorUserID
        LEFT JOIN ContactDetails cc ON cc.UserID = r.EditUserID
        LEFT JOIN MDRFQStatus s ON s.MDRFQStatusID = r.MDRFQStatusID
        LEFT JOIN MDRFQCancellationReasons cr ON cr.MDRFQCancellationReasonID = r.MDRFQCancellationReasonID
        INNER JOIN MDGovernmentType d ON r.[OOSPublisherID] = d.[GovernmentTypeID]
        LEFT JOIN MDRFQAuthoriserStatus au ON au.MDRFQAuthoriserStatusID = r.MDRFQAuthoriserStatusID
        LEFT JOIN RFQPoints rp ON rp.RFQID = r.RFQID
        LEFT JOIN RFQCriteria rc ON rc.RFQID = r.RFQID AND rc.Deleted = 0
		LEFT JOIN RFQComment rfc ON rfc.CSDRFQCode = r.CSDRFQCode
	
	WHERE
        r.CSDRFQCode = @CSDRFQCode;
END
GO

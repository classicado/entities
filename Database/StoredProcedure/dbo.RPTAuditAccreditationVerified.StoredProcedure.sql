USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTAuditAccreditationVerified]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Elsabe
-- Create date: 
-- Description:	Compliance history report
-- =======================================================================

-- [dbo].[RPTAuditAccreditationVerified] 'MAAA0003346','2024-07-24'
-- MAAA0026320

--select * from ContactDetails
--where Email='mphoke91@gmail.com'


CREATE PROCEDURE [dbo].[RPTAuditAccreditationVerified]
    @SupplierNumber VARCHAR(11),
    @EffectiveDate DATETIME
AS
BEGIN
    SET NOCOUNT ON;
    SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    DECLARE @SupplierIdentificationID INT;

    -- Get Supplier Identification ID from the SupplierNumber
    SELECT @SupplierIdentificationID = MasterSupplierIdentificationID
    FROM [dbo].[MasterSupplierIdentification] WITH (NOLOCK)
    WHERE [SupplierNumber] = @SupplierNumber;

    -- CTE for accreditations combining master and request data
    WITH accreditations AS (
        -- Get master records of all accreditations
        SELECT
            ROW_NUMBER() OVER (ORDER BY ma.EditDate DESC) AS rnk,
            'Master' AS [Type],
            msi.MasterSupplierIdentificationID,
            msi.SupplierNumber,
            ma.MasterAccreditationID,
            0 AS RequestAccreditationID,
            ma.AccreditationBodyID,
            ma.AccreditationNumber,
            mda.Name AS AccreditationName,
            ma.RegistrationDate,
            ma.ExpiryDate,
            mdas.Name AS AccreditationStatus,
            ma.Description AS AccreditationDetail,
            CASE c.IsPotentiallyEmerging
                WHEN 1 THEN 'Yes'
                WHEN 0 THEN 'No'
                ELSE 'n/a'
            END AS IsPotentiallyEmerging,
            ma.IsVerified,
            cd.Email AS UserName,
            ma.EditDate AS StatusChangeDate,
            CASE ma.IsActive
                WHEN 1 THEN 'Yes'
                WHEN 0 THEN 'No'
            END AS Status,
            'Yes' AS StatusChange,
            MT.AssessmentDate,
            MT.Category,
            MT.SubCategory,
            MT.StarGrading,
            MT.StatusText AS TGCSAStatus,
            mt.Url,
            mt.VerificationDate
        FROM MasterSupplierIdentification msi
        LEFT JOIN MasterSupplierDetail msd ON msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
        LEFT JOIN LinkMasterSupplierAccreditation la ON la.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
        LEFT JOIN MasterAccreditation ma ON ma.MasterAccreditationID = la.MasterAccreditationID
        LEFT JOIN MDAccreditationBody mda ON mda.AccreditationBodyID = ma.AccreditationBodyID
        LEFT JOIN MDAccreditationStatus mdas ON mdas.AccreditationStatusID = ma.StatusID
        LEFT JOIN ContactDetails cd ON cd.UserID = ma.EditUser
        LEFT JOIN MasterCIDBGradingInformation c ON c.MasterAccreditationID = ma.MasterAccreditationID
        LEFT JOIN masterTGCSA mt ON mt.MasterAccreditationID = ma.MasterAccreditationID
        WHERE msi.MasterSupplierIdentificationID = @SupplierIdentificationID
        -- Uncomment if needed:
        -- AND (CONVERT(DATE, msd.EditDate, 103) >= CONVERT(DATE, @EffectiveDate, 103) OR
        --      CONVERT(DATE, msd.CreatedDate, 103) >= CONVERT(DATE, @EffectiveDate, 103))
        AND ma.IsVerified = 1
        AND ma.MasterAccreditationID <> 0

        UNION ALL

        -- Get request records that come from masters (MasterAccreditationID <> 0)
        SELECT 
            ROW_NUMBER() OVER (ORDER BY ra.EditDate DESC) AS rnk,
            'Request' AS [Type],
            rsi.MasterSupplierIdentificationID,
            msi.SupplierNumber,
            ra.MasterAccreditationID,
            ra.RequestAccreditationID,
            ra.AccreditationBodyID,
            ra.AccreditationNumber,
            mda.Name AS AccreditationName,
            ra.RegistrationDate,
            ra.ExpiryDate,
            mdas.Name AS AccreditationStatus,
            ra.Description AS AccreditationDetail,
            CASE c.IsPotentiallyEmerging
                WHEN 1 THEN 'Yes'
                WHEN 0 THEN 'No'
                ELSE 'n/a'
            END AS IsPotentiallyEmerging,
            ra.IsVerified,
            cd.Email AS UserName,
            ra.EditDate AS StatusChangeDate,
            CASE ra.IsActive
                WHEN 1 THEN 'Yes'
                WHEN 0 THEN 'No'
            END AS Status,
            NULL AS StatusChange,
            MT.AssessmentDate,
            MT.Category,
            MT.SubCategory,
            MT.StarGrading,
            MT.StatusText AS TGCSAStatus,
            mt.Url,
            mt.VerificationDate
        FROM [Request] r
        LEFT JOIN LinkRequestSupplier lrs ON lrs.RequestID = r.RequestID
        LEFT JOIN RequestSupplierIdentification rsi ON rsi.RequestSupplierIdentificationID = lrs.RequestSupplierIdentificationID
        LEFT JOIN RequestDetail rd ON rd.RequestID = r.RequestID
        LEFT JOIN LinkRequestAccreditation la ON la.RequestDetailID = rd.RequestDetailID
        LEFT JOIN RequestAccreditation ra ON ra.RequestAccreditationID = la.RequestAccreditationID
        LEFT JOIN MDAccreditationBody mda ON mda.AccreditationBodyID = ra.AccreditationBodyID
        LEFT JOIN MDAccreditationStatus mdas ON mdas.AccreditationStatusID = ra.StatusID
        LEFT JOIN ContactDetails cd ON cd.UserID = ra.EditUser
        LEFT JOIN MasterSupplierIdentification msi ON msi.MasterSupplierIdentificationID = rsi.MasterSupplierIdentificationID
        LEFT JOIN RequestCIDBGradingInformation c ON c.RequestAccreditationID = ra.RequestAccreditationID
        LEFT JOIN RequestTGCSA mt ON mt.RequestAccreditationID = ra.RequestAccreditationID
        LEFT JOIN RequestSupplierDetail rsd ON rsd.RequestSupplierIdentificationID = rsi.RequestSupplierIdentificationID
        WHERE r.RequestStateID = 5
        AND rsi.MasterSupplierIdentificationID = @SupplierIdentificationID
		AND mda.Name  = 'CIDB'
        -- Uncomment if needed:
        -- AND (CONVERT(DATE, rsd.EditDate, 103) >= CONVERT(DATE, @EffectiveDate, 103) OR
        --      CONVERT(DATE, rsd.CreatedDate, 103) >= CONVERT(DATE, @EffectiveDate, 103))
        AND ra.MasterAccreditationID <> 0
        AND ra.IsVerified = 1
    ),

    final AS (
        SELECT 
            BINARY_CHECKSUM(
                a.AccreditationNumber,
                a.AccreditationBodyID,
                a.RegistrationDate,
                a.ExpiryDate,
                a.IsPotentiallyEmerging,
                a.AccreditationDetail,
                a.AccreditationStatus,
                a.Status,
                a.AssessmentDate,
                a.Category,
                a.SubCategory,
                a.StarGrading,
                a.TGCSAStatus,
                a.Url,
                a.VerificationDate
            ) AS checkpreviousandnext,
            a.*
        FROM accreditations a
    )

    -- Select the results based on checksums and other criteria
    SELECT a.checkpreviousandnext AS c1, b.checkpreviousandnext AS c2, a.*
    FROM final a
    LEFT JOIN final b ON a.rnk = b.rnk - 1
    WHERE a.rnk = 1
    AND (CONVERT(DATE, a.StatusChangeDate, 103) <= CONVERT(DATE, @EffectiveDate, 103) 
    OR a.StatusChangeDate IS NULL 
    OR a.StatusChangeDate = '')
    
    UNION
    
    SELECT a.checkpreviousandnext AS c1, b.checkpreviousandnext AS c2, a.*
    FROM final a
    LEFT JOIN final b ON a.rnk = b.rnk - 1
    WHERE a.[Type] = 'Request' AND b.AccreditationNumber IS NOT NULL
    AND (CONVERT(DATE, a.StatusChangeDate, 103) <= CONVERT(DATE, @EffectiveDate, 103)
    OR a.StatusChangeDate IS NULL 
    OR a.StatusChangeDate = '')
    ORDER BY a.StatusChangeDate DESC;

END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQ]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[AddUpdateRFQ]
(
    -- Existing parameters
    @RFQID INT,
    @OOSPublisherID INT,
    @OOsRFQCode VARCHAR(500),
    @CSDRFQCode UNIQUEIDENTIFIER,
    @Title VARCHAR(225),
    @RFQDistributorUserID INT,
    @GeneralInformation VARCHAR(500),
    @StartDate DATETIME,
    @ClosingDate DATETIME,
    @ValidityDate DATETIME,
    @CreatedUserID INT,
    @CreatedDate DATETIME,
    @EditUserID INT,
    @EditDate DATETIME,
    @Deleted BIT,
    @EnquiryEmail VARCHAR(255), 
    @RFQIDOut INT OUTPUT,
    @CSDRFQCodeOut UNIQUEIDENTIFIER OUTPUT,
    @MDRFQStatusID INT = NULL,
    @MDRFQCancellationReasonID INT,
    @Comment VARCHAR(MAX),
    @PreferentialPointsID INT = 1,
    @IsThereBriefingSession BIT,
    @IsBriefingSessionCompulsory BIT = NULL,
    @BriefingSessionDateTime DATETIME = NULL,
    @BriefingSessionVenueLink VARCHAR(500) = NULL,

	@DateForClarification DATETIME,
    -- New point-based fields
	@RFQPointID INT,
    @People INT,
    @BlackPeople INT,
    @Youth INT,
    @BlackYouth INT,
    @Women INT,
    @BlackWomen INT,
    @Disabled INT,
    @BlackDisabled INT,
    @MilitaryVeterans INT,
    @BlackMilitaryVeterans INT,
    @Cooperatives INT,
    @BlackCooperatives INT,
    @RuralAreasOrTownships INT,
    @BlackRuralAreasOrTownships INT,
    @Other INT,
    @BlackOther INT,
    @EME INT,
    @QSE INT,
	@GE INT,
    @TotalPoints INT,
    -- Table-valued parameters for Goals, Criteria, and Attachments
   @GoalsTable dbo.RFQGoalsType READONLY,
    -- Parameters for updating FunctionalityEvaluation separately
	@ProcurementGoal VARCHAR(50) ,
	@MinimumThresholdScore INT,
	@FunctionalityEvaluationRequired BIT
)
AS
BEGIN
    SET NOCOUNT ON;
	BEGIN TRANSACTION;
	
    -- Insert or update the RFQ information
    IF(@RFQID = 0)
    BEGIN
		-- Insert the RFQ
		 INSERT INTO [dbo].[RFQ]
			(
				[OOSPublisherID], [OOsRFQCode], [CSDRFQCode], [Title],
				[RFQDistributorUserID], [GeneralInformation], [StartDate],
				[ClosingDate], [ValidityDate], [CreatedUserID], [CreatedDate],
				[EditUserID], [EditDate], [Deleted], [EnquiryEmail],
				[MDRFQStatusID], [MDRFQCancellationReasonID], [PreferentialPointsID],
				[IsThereBriefingSession], [IsBriefingSessionCompulsory],
				[BriefingSessionDateTime], [BriefingSessionVenueLink],[DateForClarification],[FunctionalityEvaluationRequired],[MinimumThresholdScore]
			)
			VALUES
			(
            @OOSPublisherID, @OOsRFQCode, NEWID(), @Title, @RFQDistributorUserID,
            @GeneralInformation, @StartDate, @ClosingDate, @ValidityDate,
            @CreatedUserID, GETDATE(), @EditUserID, GETDATE(), @Deleted,
            @EnquiryEmail, @MDRFQStatusID, @MDRFQCancellationReasonID,
            1, @IsThereBriefingSession, @IsBriefingSessionCompulsory,
            @BriefingSessionDateTime, @BriefingSessionVenueLink, @DateForClarification,@FunctionalityEvaluationRequired,@MinimumThresholdScore
			);

        -- Get inserted RFQID and CSDRFQCode
        SET @RFQIDOut = SCOPE_IDENTITY();
        SET @CSDRFQCodeOut = (SELECT TOP 1 [CSDRFQCode] FROM [dbo].[RFQ] WHERE RFQID = @RFQIDOut);

		-- Insert Workflow Group Links (if necessary)
		INSERT INTO LinkRFQWorkflowGroup (RFQID, WorkflowGroupId)
        SELECT DISTINCT @RFQIDOut, g.WorkflowGroupId
        FROM LinkOrganOfStateRoleWorkflowGroup g
        WHERE UserId = @CreatedUserID;
    END
    ELSE
    BEGIN
        -- Update the existing RFQ
        UPDATE [dbo].[RFQ]
        SET
            [OOSPublisherID] = @OOSPublisherID,
            [OOsRFQCode] = @OOsRFQCode,
            [CSDRFQCode] = @CSDRFQCode,
            [Title] = @Title,
            [RFQDistributorUserID] = @RFQDistributorUserID,
            [GeneralInformation] = @GeneralInformation,
            [StartDate] = @StartDate,
            [ClosingDate] = @ClosingDate,
            [ValidityDate] = @ValidityDate,
            [EditUserID] = @EditUserID,
            [EditDate] = GETDATE(),
            [Deleted] = @Deleted,
            [EnquiryEmail] = @EnquiryEmail,
            [MDRFQStatusID] = ISNULL(@MDRFQStatusID, MDRFQStatusID),
            [MDRFQCancellationReasonID] = @MDRFQCancellationReasonID,
            [PreferentialPointsID] = 1,
            [IsThereBriefingSession] = @IsThereBriefingSession,
            [IsBriefingSessionCompulsory] = @IsBriefingSessionCompulsory,
            [BriefingSessionDateTime] = @BriefingSessionDateTime,
            [BriefingSessionVenueLink] = @BriefingSessionVenueLink,
			[DateForClarification] = @DateForClarification,
			[FunctionalityEvaluationRequired] = @FunctionalityEvaluationRequired,
			[MinimumThresholdScore] = @MinimumThresholdScore
			
        WHERE RFQID = @RFQID;

        -- Set output values for update
        SET @RFQIDOut = @RFQID;
        SET @CSDRFQCodeOut = (SELECT TOP 1 [CSDRFQCode] FROM [dbo].[RFQ] WHERE RFQID = @RFQIDOut);
    END;
	

DECLARE @GoalsPointsTotal INT;

-- Calculate the total points for non-deleted goals
SELECT @GoalsPointsTotal = ISNULL(SUM(Points), 0)
FROM dbo.RFQGoals
WHERE RFQID = @RFQIDOut AND Deleted = 0;

-- Update TotalPoints by including points from RFQGoals
SET @TotalPoints = @TotalPoints + ISNULL(@GoalsPointsTotal, 0);

-- Step 2: Update RFQPoints
UPDATE dbo.RFQPoints
SET TotalPoints = @TotalPoints
WHERE RFQID = @RFQIDOut;

    -- Step 2: Update RFQPoints
    MERGE INTO dbo.RFQPoints AS target
    USING (SELECT @RFQIDOut AS RFQID) AS source
    ON (target.RFQID = source.RFQID )
    WHEN MATCHED THEN
        UPDATE SET 
            [People] = @People,
            [BlackPeople] = @BlackPeople,
            [Youth] = @Youth,
            [BlackYouth] = @BlackYouth,
            [Women] = @Women,
            [BlackWomen] = @BlackWomen,
            [Disabled] = @Disabled,
            [BlackDisabled] = @BlackDisabled,
            [MilitaryVeterans] = @MilitaryVeterans,
            [BlackMilitaryVeterans] = @BlackMilitaryVeterans,
            [Cooperatives] = @Cooperatives,
            [BlackCooperatives] = @BlackCooperatives,
            [RuralAreasOrTownships] = @RuralAreasOrTownships,
            [BlackRuralAreasOrTownships] = @BlackRuralAreasOrTownships,
            [Other] = @Other,
            [BlackOther] = @BlackOther,
            [EME] = @EME,
            [QSE] = @QSE,
            [GE] = @GE,
            [TotalPoints] = @TotalPoints,
            [ProcurementGoal] = @ProcurementGoal
    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            [RFQID], [People], [BlackPeople], [Youth], [BlackYouth], [Women],
            [BlackWomen], [Disabled], [BlackDisabled], [MilitaryVeterans], [BlackMilitaryVeterans],
            [Cooperatives], [BlackCooperatives], [RuralAreasOrTownships], [BlackRuralAreasOrTownships],
            [Other], [BlackOther], [EME], [QSE], [GE], [TotalPoints], [ProcurementGoal]
        )
        VALUES (
            @RFQIDOut, @People, @BlackPeople, @Youth, @BlackYouth, @Women,
            @BlackWomen, @Disabled, @BlackDisabled, @MilitaryVeterans, @BlackMilitaryVeterans,
            @Cooperatives, @BlackCooperatives, @RuralAreasOrTownships, @BlackRuralAreasOrTownships,
            @Other, @BlackOther, @EME, @QSE, @GE, @TotalPoints, @ProcurementGoal
        );

MERGE INTO dbo.RFQGoals AS target
USING @GoalsTable AS source
ON (target.GoalID = source.GoalID AND target.RFQID = @RFQIDOut)
WHEN MATCHED THEN
    UPDATE SET 
        target.Description = source.Description,
        target.Points = source.Points,
        target.EditedUserID = @EditUserID,
        target.EditedDate = GETDATE(),
        target.Deleted = 0  -- Reactivates the goal if it was previously marked as deleted
WHEN NOT MATCHED BY TARGET THEN
    INSERT (RFQID, Description, Points, CreatedUserID, CreatedDate, EditedUserID, EditedDate, Deleted)
    VALUES (@RFQIDOut, source.Description, source.Points, source.CreatedUserID, GETDATE(), source.EditedUserID, GETDATE(), source.Deleted);

SELECT 
	@RFQIDOut AS RFQIDOut,
	@CSDRFQCodeOut AS CSDRFQCodeOut;

    -- Insert log entry for audit purposes
    INSERT INTO [dbo].[RFQLog]
    (
        RFQID, [OOSPublisherID], [OOsRFQCode], [CSDRFQCode], [Title],
        [RFQDistributorUserID], [GeneralInformation], [StartDate], [ClosingDate],
        [ValidityDate], [CreatedUserID], [CreatedDate], [EditUserID], [EditDate],
        [Deleted], [EnquiryEmail], [MDRFQStatusID], [MDRFQCancellationReasonID],
        [InvitedSupplierCount], [RFQFilesCount], [PreferentialPointsID],
        [IsThereBriefingSession], [IsBriefingSessionCompulsory],
        [BriefingSessionDateTime], [BriefingSessionVenueLink]
    )
    SELECT 
        RFQID, [OOSPublisherID], [OOsRFQCode], [CSDRFQCode], [Title],
        [RFQDistributorUserID], [GeneralInformation], [StartDate], [ClosingDate],
        [ValidityDate], [CreatedUserID], [CreatedDate], [EditUserID], [EditDate],
        [Deleted], [EnquiryEmail], [MDRFQStatusID], [MDRFQCancellationReasonID],
        (SELECT COUNT(*) FROM [dbo].[LinkSupplierRFQ] WHERE RFQID = @RFQIDOut),
        (SELECT COUNT(*) FROM [dbo].[RFQFile] WHERE RFQID = @RFQIDOut AND Deleted = 0),
        [PreferentialPointsID], [IsThereBriefingSession], [IsBriefingSessionCompulsory],
        [BriefingSessionDateTime], [BriefingSessionVenueLink]
    FROM [dbo].[RFQ]
    WHERE RFQID = @RFQIDOut;
COMMIT TRANSACTION;
END;
GO

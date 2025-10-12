USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestBBBEE]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestBBBEE
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestBBBEE]
(
@RequestBBBEEID int,
@IsNotAvailable bit,
@IsNonCompliantContributorAcknowledgement bit,
@IsAreExemptedMicroEnterprise bit,
@EMESectorCharter varchar(50),
@IsAnnualTotalRevenueEqualLessEMEThreshold bit,
@BBBEEVerificationRegulatorID int,
@SANASBBBEEVerificationAgencyID int,
@BBBEEStatusLevelOfContributorID int,
@CreatedUserID int,
@CreatedDate datetime,
@EditUserID int,
@EditDate datetime,
@RequestBBBEEIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RequestBBBEEID = 0)
BEGIN

INSERT INTO [dbo].[RequestBBBEE]
(
    [IsNotAvailable],
    [IsNonCompliantContributorAcknowledgement],
    [IsAreExemptedMicroEnterprise],
    [EMESectorCharter],
    [RevenueEqualLessEMEThreshold],
    [BBBEEVerificationRegulatorID],
    [SANASBBBEEVerificationAgencyID],
    [BBBEEStatusLevelOfContributorID],
    [CreatedUserID],
    [CreatedDate],
    [EditUserID],
    [EditDate]
    
)
VALUES
(
    @IsNotAvailable,
    @IsNonCompliantContributorAcknowledgement,
    @IsAreExemptedMicroEnterprise,
    @EMESectorCharter,
    @IsAnnualTotalRevenueEqualLessEMEThreshold,
    @BBBEEVerificationRegulatorID,
    @SANASBBBEEVerificationAgencyID,
    @BBBEEStatusLevelOfContributorID,
    @CreatedUserID,
    @CreatedDate,
    @EditUserID,
    @EditDate
    
)

SET @RequestBBBEEIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RequestBBBEE]
SET
    [IsNotAvailable] = @IsNotAvailable,
    [IsNonCompliantContributorAcknowledgement] = @IsNonCompliantContributorAcknowledgement,
    [IsAreExemptedMicroEnterprise] = @IsAreExemptedMicroEnterprise,
    [EMESectorCharter] = @EMESectorCharter,
    [RevenueEqualLessEMEThreshold] = @IsAnnualTotalRevenueEqualLessEMEThreshold,
    [BBBEEVerificationRegulatorID] = @BBBEEVerificationRegulatorID,
    [SANASBBBEEVerificationAgencyID] = @SANASBBBEEVerificationAgencyID,
    [BBBEEStatusLevelOfContributorID] = @BBBEEStatusLevelOfContributorID,
    [CreatedUserID] = @CreatedUserID,
    [CreatedDate] = @CreatedDate,
    [EditUserID] = @EditUserID,
    [EditDate] = @EditDate
    
WHERE
    RequestBBBEEID = @RequestBBBEEID

SET @RequestBBBEEIDOut = @RequestBBBEEID
END
END

GO

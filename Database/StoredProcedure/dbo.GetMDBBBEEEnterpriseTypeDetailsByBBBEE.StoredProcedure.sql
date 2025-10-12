USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEEEnterpriseTypeDetailsByBBBEE]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBBBEEEnterpriseType
-- exec [GetMDBBBEEEnterpriseTypeDetailsByBBBEE] 1, 0
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEEEnterpriseTypeDetailsByBBBEE]
(
    @RequestBBBEEDetailsID int,
    @MasterBBBEEDetailsID int,
	@SupplierSubClassificationID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	DECLARE @SectorCharterID INT, @AnnualTurnover Numeric(18,2), @FinYearEndDate DateTime, @SCRevisedDate DateTime,
	@IsSpecialised Bit

	--Get BBBEE details
	IF(@RequestBBBEEDetailsID > 0)
	BEGIN
		SELECT
			@SectorCharterID = (CASE WHEN BB.SubSectorCharterID <> 0 AND BB.SubSectorCharterID is not null
			THEN BB.SubSectorCharterID
			ELSE BB.SectorCharterID END
			),
			@AnnualTurnover = SBD.AnnualTurnover,
			@FinYearEndDate = SBD.FinancialYearEndDate
		FROM	
			RequestBBBEEDetails BB
			INNER JOIN RequestBBBEESBDDetails SBD
				ON SBD.RequestBBBEEDetailsID = BB.RequestBBBEEDetailsID
		WHERE
			BB.RequestBBBEEDetailsID = @RequestBBBEEDetailsID
	END ELSE IF(@MasterBBBEEDetailsID > 0)
	BEGIN
		SELECT
			@SectorCharterID = (CASE WHEN BB.SubSectorCharterID <> 0 AND BB.SubSectorCharterID <> null
			THEN BB.SubSectorCharterID
			ELSE BB.SectorCharterID END
			),
			@AnnualTurnover = SBD.AnnualTurnover,
			@FinYearEndDate = SBD.FinancialYearEndDate
		FROM	
			MasterBBBEEDetails BB
			INNER JOIN MasterBBBEESBDDetails SBD
				ON SBD.MasterBBBEEDetailsID = BB.MasterBBBEEDetailsID
		WHERE
			BB.MasterBBBEEDetailsID = @MasterBBBEEDetailsID
	END

	--Get sector charter revised date
	SELECT
		@SCRevisedDate = SC.RevisedEffectiveDate
	FROM
		MDBBBEESectorCharter SC
	WHERE
		SectorCharterID = @SectorCharterID

	--Check supplier specialised
	IF EXISTS (
		SELECT 1 FROM MDBBBEESpecialisedEnterprises
		WHERE SupplierSubClassificationID = @SupplierSubClassificationID
		AND IsActive = 1 AND EffectiveDate >= GETDATE()
	)
	BEGIN
		SET @IsSpecialised = 1
	END

	CREATE TABLE #EnterpriseType (
		[EnterpriseTypeID] [int] NULL,
		[Name] [varchar](50) NULL,
		[Code] [varchar](10) NULL,
		[IsActive] [bit] NULL,
		[EffectiveDate] [datetime] NULL,
		[NumberOfElementsRequired] [int] NULL)

	INSERT INTO #EnterpriseType
	SELECT
        ET.[EnterpriseTypeID],
        ET.[Name],
        ET.[Code],
        ET.[IsActive],
        ET.[EffectiveDate],
        ET.[NumberOfElementsRequired]
	FROM
        [MDBBBEEEnterpriseType] ET
		INNER JOIN MDBBBEETurnoverThreshold TT
		ON TT.EnterpriseTypeID = ET.EnterpriseTypeID
	WHERE
		TT.SectorCharterID = @SectorCharterID
		AND (
			(@SCRevisedDate is not null AND @FinYearEndDate < @SCRevisedDate AND @AnnualTurnover BETWEEN TT.OldThresholdMin AND TT.OldThresholdMax)
			OR
			(@SCRevisedDate is not null AND @FinYearEndDate >= @SCRevisedDate AND @AnnualTurnover BETWEEN TT.NewThresholdMin AND TT.NewThresholdMax)
			OR
			(@SCRevisedDate is null AND @AnnualTurnover BETWEEN TT.OldThresholdMin AND TT.OldThresholdMax)
		)

	IF(@IsSpecialised = 1)
	BEGIN
		SELECT 
			EnterpriseTypeID
			Name,
			Code,
			IsActive,
			EffectiveDate,
			NumberOfElementsRequired 
		FROM [MDBBBEEEnterpriseType] 
		WHERE Code = (SELECT TOP 1 Code + 'S' FROM #EnterpriseType)
	END ELSE
	BEGIN
		SELECT * FROM #EnterpriseType
	END
       
	DROP TABLE #EnterpriseType 
END
GO

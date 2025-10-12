USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDGovernmentType]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDGovernmentType
-- =============================================

-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-05-09
-- Description:	Inserts or updates a MDGovernmentType

CREATE PROCEDURE [dbo].[AddUpdateMDGovernmentType]
	 @GovernmentTypeID INT = 0
	,@SupplierClassificationID INT = 0
	,@SupplierSubClassificationID INT = 0
	,@Name VARCHAR(200)
	,@IsActive BIT = 1
	,@IsEdit BIT = 0
	,@EffectiveDate DATETIME = '1900-01-01'
	,@GovernmentTypeIDOut INT OUTPUT
	,@OoSIDNumber Varchar(50) = ''
	,@DPSAdepartmentCode Varchar(10) = ''
AS
BEGIN
	SET NOCOUNT ON;
	DECLARE @LinkIndicatorID INT = 0
	DECLARE @MAXGovernmentTypeID INT = 0

	--Check to insert
	IF(@GovernmentTypeID > 0 AND @IsEdit = 0)
			BEGIN
			SELECT @MAXGovernmentTypeID = MAX([GovernmentTypeID]) + 1 FROM [dbo].[MDGovernmentType] WITH(NOLOCK)

			INSERT INTO [dbo].[MDGovernmentType]
					([GovernmentTypeID]
					,[Code]
					,[Name]
					,[IsActive]
					,[EffectiveDate]
					,[OoSIDNumber]
					,[DPSAdepartmentCode])
			VALUES
					(@MAXGovernmentTypeID
					,'A' + Cast(@MAXGovernmentTypeID AS VArchar(50))
					,@Name
					,@IsActive
					,GETDATE()
					,@OoSIDNumber
					,@DPSAdepartmentCode);

			SET @GovernmentTypeIDOut = @MAXGovernmentTypeID

			IF @GovernmentTypeIDOut > 0
				BEGIN
					SELECT @LinkIndicatorID = MAX([LinkIndicatorID]) + 1 FROM [dbo].[LinkIndicator] WITH(NOLOCK)
 
					INSERT INTO [dbo].[LinkIndicator]
						   ([LinkIndicatorID]
						   ,[SupplierClassificationID]
						   ,[SupplierSubClassificationID]
						   ,[GovernmentTypeID]
						   ,[IsActive])
					 VALUES
						   (@LinkIndicatorID
						   ,@SupplierClassificationID
						   ,@SupplierSubClassificationID
						   ,@MAXGovernmentTypeID
						   ,1)

					INSERT INTO [dbo].[LinkRole]
					SELECT @LinkIndicatorID, LR.RoleID FROM [dbo].[LinkRole] LR WITH(NOLOCK) 
					JOIN [dbo].[LinkIndicator] LI WITH(NOLOCK)
					ON LI.[LinkIndicatorID] = LR.[LinkIndicatorID]
					WHERE LI.[SupplierClassificationID] = @SupplierClassificationID
					AND LI.[SupplierSubClassificationID] = @SupplierSubClassificationID
					AND LI.[GovernmentTypeID] = @GovernmentTypeID
				END
			ELSE
				BEGIN
					SET @LinkIndicatorID = 0
				END

			IF @GovernmentTypeIDOut > 0 AND @LinkIndicatorID > 0
				BEGIN
					INSERT INTO [dbo].[SystemRequirementsIndicator]
					   ([SystemRequirementsIndicatorID]
					   ,[SAIDNumber]
					   ,[ForeignIDNumber]
					   ,[ForeignPassportNumber]
					   ,[SACompanyOrCCRegNumber]
					   ,[ForeignCompanyRegNumber]
					   ,[SATrustRegNumber]
					   ,[ForeignTrustRegNumber]
					   ,[InternalIdentificationNumber]
					   ,[PAYE]
					   ,[VATNumber]
					   ,[IncomeTaxRefNumber]
					   ,[CIPCSuffix]
					   ,[IsActive]
					   ,[InternationalSecuritiesIdentificationNumber]
					   ,[LinkIndicatorID]
					   ,[WorkPermitNumber]
					   ,[CountryID]
					   ,[IDTypeID])
					SELECT (SELECT MAX([SystemRequirementsIndicatorID]) FROM [dbo].[SystemRequirementsIndicator] WITH(NOLOCK)) + (Row_number() over (order by SRI.[SAIDNumber])),
						  SRI.[SAIDNumber]
						  ,SRI.[ForeignIDNumber]
						  ,SRI.[ForeignPassportNumber]
						  ,SRI.[SACompanyOrCCRegNumber]
						  ,SRI.[ForeignCompanyRegNumber]
						  ,SRI.[SATrustRegNumber]
						  ,SRI.[ForeignTrustRegNumber]
						  ,SRI.[InternalIdentificationNumber]
						  ,SRI.[PAYE]
						  ,SRI.[VATNumber]
						  ,SRI.[IncomeTaxRefNumber]
						  ,SRI.[CIPCSuffix]
						  ,SRI.[IsActive]
						  ,SRI.[InternationalSecuritiesIdentificationNumber]
						  ,@LinkIndicatorID
						  ,SRI.[WorkPermitNumber]
						  ,SRI.[CountryID]
						  ,SRI.[IDTypeID]
					FROM [dbo].[SystemRequirementsIndicator] SRI WITH(NOLOCK) 
					JOIN [dbo].[LinkIndicator] LI WITH(NOLOCK)
					ON LI.[LinkIndicatorID] = SRI.[LinkIndicatorID]
					WHERE LI.[SupplierClassificationID] = @SupplierClassificationID
					AND LI.[SupplierSubClassificationID] = @SupplierSubClassificationID
					AND LI.[GovernmentTypeID] = @GovernmentTypeID
					GROUP BY SRI.[SAIDNumber]
						  ,SRI.[ForeignIDNumber]
						  ,SRI.[ForeignPassportNumber]
						  ,SRI.[SACompanyOrCCRegNumber]
						  ,SRI.[ForeignCompanyRegNumber]
						  ,SRI.[SATrustRegNumber]
						  ,SRI.[ForeignTrustRegNumber]
						  ,SRI.[InternalIdentificationNumber]
						  ,SRI.[PAYE]
						  ,SRI.[VATNumber]
						  ,SRI.[IncomeTaxRefNumber]
						  ,SRI.[CIPCSuffix]
						  ,SRI.[IsActive]
						  ,SRI.[InternationalSecuritiesIdentificationNumber]
						  ,SRI.[WorkPermitNumber]
						  ,SRI.[CountryID]
						  ,SRI.[IDTypeID]
				END
		END
	ELSE IF (@GovernmentTypeID > 0 AND @IsEdit = 1)
		BEGIN

			UPDATE [dbo].[MDGovernmentType] SET
				 [Name] = @Name
				,[IsActive] = @IsActive
				,[OoSIDNumber] = @OoSIDNumber
				,[DPSAdepartmentCode] = @DPSAdepartmentCode
			WHERE
				[GovernmentTypeID] = @GovernmentTypeID;

			SET @GovernmentTypeIDOut = @GovernmentTypeID
		END
	ELSE
		BEGIN
			SET @GovernmentTypeIDOut = 0
		END

END
GO

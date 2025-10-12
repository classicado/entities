USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSupplierSearchParameter]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 
CREATE PROCEDURE [dbo].[AddUpdateSupplierSearchParameter]
(
	@RFQSearchCriteriasID Int,
	@RFQID int,
	@CSDRFQCode uniqueidentifier,
	@SupplierCommodity Varchar(500),
	@SupplierLocation Varchar(500),
	@SelectedSupplierTaxStatus bit,
	@SelectedSupplierLocalAddress bit,
	@HasValidBankAccount bit,
	@HasYouth Bit,
	@HasDisabled bit,
	@HasMilitaryVets bit,
	@HasWomen bit,
	@HasCooperative bit,
	@HasLivingAreaInRTU bit,
	@EntTypeEME bit,
	@EntTypeQSE bit,
	@EntTypeGE bit,
	@SelectedBeeStatusLevel varchar(50),
	@SelectedBeeStatusLevelDescription varchar(50),
	@SelectedPPPFADemographicOperator varchar(50),
	@SelectedPPPFACriteria varchar(50),
	@ShowHasLivingAreaInRTU bit,
	@Ownership51Perc Bit,
	@SelectedAccBodies Varchar(max),
	@AccPotentiallyEmerging Bit,
	@SelectedAccOperator Varchar(50)

)
AS
BEGIN
	SET NOCOUNT ON;
	SET IDENTITY_INSERT RPTRFQSearchCriterias ON;
		INSERT INTO [dbo].RPTRFQSearchCriterias
			   ([RFQSearchCriteriasID]
			   ,[RFQID]
				,[CSDRFQCode]
			   ,[SupplierCommodity]
			   ,[SupplierLocation]
			   ,[SelectedSupplierTaxStatus]
			   ,[SelectedSupplierLocalAddress]
			   ,[HasValidBankAccount]
			   ,[HasYouth]
			   ,[HasDisabled]
			   ,[HasMilitaryVets]
			   ,[HasWomen]
			   ,[HasCooperative]
			   ,[HasLivingAreaInRTU]
			   ,[EntTypeEME]
			   ,[EntTypeQSE]
			   ,[EntTypeGE]
			   ,[SelectedBeeStatusLevel]
			   ,[SelectedBeeStatusLevelDescription]
			   ,[SelectedPPPFADemographicOperator]
			   ,[SelectedPPPFACriteria]
			   ,[ShowHasLivingAreaInRTU]
			   ,[Ownership51Perc]
			   ,[AccPotentiallyEmerging]
			   ,[SelectedAccBodies]
			   ,[SelectedAccOperator])
		 VALUES
			   (@RFQSearchCriteriasID
			   ,@RFQID
			   ,@CSDRFQCode
			   ,@SupplierCommodity
			   ,@SupplierLocation
			   ,@SelectedSupplierTaxStatus
			   ,@SelectedSupplierLocalAddress
			   ,@HasValidBankAccount
			   ,@HasYouth
			   ,@HasDisabled
			   ,@HasMilitaryVets
			   ,@HasWomen
			   ,@HasCooperative
			   ,@HasLivingAreaInRTU
			   ,@EntTypeEME
			   ,@EntTypeQSE
			   ,@EntTypeGE
			   ,@SelectedBeeStatusLevel
			   ,@SelectedBeeStatusLevelDescription
			   ,@SelectedPPPFADemographicOperator
			   ,@SelectedPPPFACriteria
			   ,@ShowHasLivingAreaInRTU
			   ,@Ownership51Perc
			   ,@AccPotentiallyEmerging
			   ,@SelectedAccBodies
			   ,@SelectedAccOperator)
			   SET IDENTITY_INSERT RPTRFQSearchCriterias OFF;
END
/****** Object:  StoredProcedure [dbo].[DailyRFQStatsNotification]    Script Date: 7/20/2021 3:47:03 PM ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DailyRFQStatsNotification]') AND type in (N'P', N'PC'))
DROP PROCEDURE [dbo].[DailyRFQStatsNotification]
GO

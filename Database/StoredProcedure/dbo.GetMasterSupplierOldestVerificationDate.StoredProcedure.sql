USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterSupplierOldestVerificationDate]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: 2019/10/17
-- Description:	Gets an indication of the oldest subset verification date
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterSupplierOldestVerificationDate]
(
	@SupplierNumber Varchar(50),
	@VerifyCIPCEnt Bit,
	@VerifyCIPCDir Bit,
	@VerifyGovEmployee Bit,
	@VerifyDHA Bit,
	@VerifyRestrictedSupp bit,
	@VerifyTax Bit,
	@VerifyBank Bit,
	@VerifyOoS Bit,
	@VerifyAccreditations Bit,
	@VerifyCIPCBBBEEDetails bit,
	@ReportReverifyHours Int,
	@ShouldReVerify Bit Output
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SET @ShouldReVerify = 0;
	Declare @LastVerificationDate DateTime = getdate()
	Declare @Date DateTime

    -- CIPC Enterprise Date Check
	if(@VerifyCIPCEnt = 1)
	BEGIN
		set @Date = (select msd.LastValidationDate from MasterSupplierIdentification msi
						inner join MasterSupplierDetail msd on msd.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
						where msi.SupplierNumber = @SupplierNumber)

		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END
	END

	-- CIPC Directors Date Check
	if(@VerifyCIPCDir = 1)
	BEGIN
		SET @Date = (select min(O.LastValidationDate) from MasterSupplierIdentification msi
					inner join LinkMasterSupplierOwnership LO on LO.MasterSupplierID = msi.MasterSupplierIdentificationID
					inner join MasterOwnership O on O.MasterOwnershipID = LO.MasterOwnershipID
					where msi.SupplierNumber = @SupplierNumber)

		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END
	END

	--Verify Gov Employee
	if(@VerifyGovEmployee = 1)
	BEGIN
		--SI Flag
		SET @Date = (select min(F.LastValidationDate) from MasterSupplierIdentification msi
					inner join MasterSupplierFlag F on F.MasterSubsetID = msi.MasterSupplierIdentificationID
					and f.SubsetID = 1
					and f.SupplierFlagTypeID = 1
					where msi.SupplierNumber = @SupplierNumber)

		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END

		--Director Flag
		SET @Date = (select min(F.LastValidationDate) from MasterSupplierIdentification msi
					inner join LinkMasterSupplierOwnership LO on LO.MasterSupplierID = msi.MasterSupplierIdentificationID
					inner join MasterOwnership O on O.MasterOwnershipID = LO.MasterOwnershipID
					inner join MasterSupplierFlag F on F.MasterSubsetID = O.MasterOwnershipID
					and f.SubsetID = 6
					and f.SupplierFlagTypeID = 1
					where msi.SupplierNumber = @SupplierNumber)

		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END
	END

	--Verify DHA
	if(@VerifyDHA = 1)
	BEGIN
		--SI Flag
		SET @Date = (select min(F.LastValidationDate) from MasterSupplierIdentification msi
					inner join MasterSupplierFlag F on F.MasterSubsetID = msi.MasterSupplierIdentificationID
					and f.SubsetID = 1
					and f.SupplierFlagTypeID = 3
					where msi.SupplierNumber = @SupplierNumber)
					
		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END

		--Director Flag
		SET @Date = (select min(F.LastValidationDate) from MasterSupplierIdentification msi
					inner join LinkMasterSupplierOwnership LO on LO.MasterSupplierID = msi.MasterSupplierIdentificationID
					inner join MasterOwnership O on O.MasterOwnershipID = LO.MasterOwnershipID
					inner join MasterSupplierFlag F on F.MasterSubsetID = O.MasterOwnershipID
					and f.SubsetID = 6
					and f.SupplierFlagTypeID = 3
					where msi.SupplierNumber = @SupplierNumber)

		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END
	END

	--Verify Restricted Supp
	if(@VerifyRestrictedSupp = 1)
	BEGIN
		--SI Flag
		SET @Date = (select min(F.LastValidationDate) from MasterSupplierIdentification msi
					inner join MasterSupplierFlag F on F.MasterSubsetID = msi.MasterSupplierIdentificationID
					and f.SubsetID = 1
					and f.SupplierFlagTypeID = 2
					where msi.SupplierNumber = @SupplierNumber)
					
		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END

		--Director Flag
		SET @Date = (select min(F.LastValidationDate) from MasterSupplierIdentification msi
					inner join LinkMasterSupplierOwnership LO on LO.MasterSupplierID = msi.MasterSupplierIdentificationID
					inner join MasterOwnership O on O.MasterOwnershipID = LO.MasterOwnershipID
					inner join MasterSupplierFlag F on F.MasterSubsetID = O.MasterOwnershipID
					and f.SubsetID = 6
					and f.SupplierFlagTypeID = 2
					where msi.SupplierNumber = @SupplierNumber)

		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END
	END

	--Verify Tax
	if(@VerifyTax = 1)
	BEGIN
		SET @Date = (select min(T.LastValidationDate) from MasterSupplierIdentification msi
					inner join LinkMasterSupplierTax LT on LT.MasterSupplierID = msi.MasterSupplierIdentificationID
					inner join MasterTax T on T.MasterTaxID = LT.MasterTaxID
					and T.IsRegistered = 1
					where msi.SupplierNumber = @SupplierNumber)

		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END
	END

	--Verify Bank
	if(@VerifyBank = 1)
	BEGIN
		SET @Date = (select min(B.BankVerificationDate) from MasterSupplierIdentification msi
					inner join LinkMasterBankAccount LB on LB.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
					inner join MasterBankAccount B on B.MasterBankAccountID = LB.MasterBankAccountID
					and B.IsActive = 1
					where msi.SupplierNumber = @SupplierNumber)

		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END
	END

	--Verify Accreditations
	if(@VerifyAccreditations = 1)
	BEGIN
		SET @Date = (select min(A.LastVerificationDate) from MasterSupplierIdentification msi
					inner join LinkMasterSupplierAccreditation LA on LA.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
					inner join MasterAccreditation A on A.MasterAccreditationID = LA.MasterAccreditationID
					and A.LastVerificationDate is not null and A.LastVerificationDate > '1900-01-01 00:00:00.000'
					where msi.SupplierNumber = @SupplierNumber)
					
		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END
	END

	--Verify CIPC BBBEE Details
	if(@VerifyCIPCBBBEEDetails = 1)
	BEGIN
		SET @Date = (select min(B.LastValidationDate) from MasterSupplierIdentification msi
					inner join LinkMasterSupplierBBBEEDetails LB on LB.MasterSupplierIdentificationID = msi.MasterSupplierIdentificationID
					inner join MasterBBBEEDetails B on B.MasterBBBEEDetailsID = LB.MasterBBBEEDetailsID
					and B.CertificateTypeID = 3
					where msi.SupplierNumber = @SupplierNumber)
					
		if(@Date is not null and @Date > '1900-01-01 00:00:00.000' and @Date < @LastVerificationDate)
		BEGIN
			set @LastVerificationDate = @Date
		END
	END

	Print(@LastVerificationDate)
	if(ABS(DATEDIFF(hour, @LastVerificationDate, getdate())) >= @ReportReverifyHours)
	BEGIN
		SET @ShouldReVerify = 1
	END
END
GO

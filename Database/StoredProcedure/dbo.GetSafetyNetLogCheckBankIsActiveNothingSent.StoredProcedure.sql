USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSafetyNetLogCheckBankIsActiveNothingSent]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSafetyNetLogCheckBankIsActiveNothingSent]
(
	@MasterBankID Varchar(50),
	@IsActive Bit Output
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @IsActive = CAST(0 AS BIT)
	Declare @BankStatus Varchar(10), @BatchDate DateTime

	--Get last bank status
    select top 1 
		@BankStatus = S.SupplierStatus,
		@BatchDate = B.BatchDate
	from 
		SafetyNetLogBatch B
		inner join SafetyNetLogBatchV2Suppliers s 
			on s.LogID = b.LogID
		inner join SafetyNetLogBatchV2BankAccounts Bank
			on Bank.SafetyNetLogBatchV2SupplierID = s.SafetyNetLogBatchV2SupplierID
	where 
		UploadDownload = 'DOWNLOAD' 
		and Bank.MasterBankID = @MasterBankID 
		and IsComplete = 1
	order by
		BatchDate desc

	if(@BankStatus = 'V')
	BEGIN
		SET @IsActive = CAST(1 AS BIT)
	END

	--If the bank is active, check that no other request is waiting for a reply uploaded after last response
	if(@IsActive = 1)
	BEGIN
		if EXISTS (
			SELECT TOP 1 *
			FROM SafetyNetLogBatch B
				inner join SafetyNetLogBatchV2Suppliers s 
					on s.LogID = b.LogID
				inner join SafetyNetLogBatchV2BankAccounts Bank
					on Bank.SafetyNetLogBatchV2SupplierID = s.SafetyNetLogBatchV2SupplierID
			where 
				UploadDownload = 'UPLOAD' 
				and Bank.MasterBankID = @MasterBankID 
				and IsComplete = 1
				AND B.BatchDate > @BatchDate
		)
		BEGIN
			SET @IsActive = CAST(0 AS BIT)
		END
	END
END
GO

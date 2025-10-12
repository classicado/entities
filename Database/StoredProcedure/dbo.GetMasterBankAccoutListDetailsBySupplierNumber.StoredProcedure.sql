USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMasterBankAccoutListDetailsBySupplierNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 2023-02-28
-- =============================================
CREATE PROCEDURE [dbo].[GetMasterBankAccoutListDetailsBySupplierNumber] --'MAAA0000421'
	@SupplierNumber varchar(50)
AS
BEGIN
    SET NOCOUNT ON;

	select 
		c.MasterBankAccountID,
		c.BankAccountTypeId,
		c.BankName,
		c.BranchNumber,
		c.BranchName,
		c.AccountNumber,
		c.AccountHolder,
		c.IsPreferredAccount,
		c.ActiveStartDate,
		c.ActiveEndDate,
		c.IsActive,
		c.CreatedUserId,
		c.CreatedDate,
		c.EditUserId,
		c.EditDate,
		(select top 1 [Name] from MDBankAccountType g where g.BankAccountTypeID = c.BankAccountTypeID) as BankAccountTypeName,
		--c.RequestStatus,
		c.BankVerificationStatusId,
		c.Title,
		c.Initials,
		c.FirstName,
		c.LastName,
		c.BankVerificationStatusID2,
		c.BankAccountStateID,
	    cast((case when c.IsIdentifierLinkedAtBank IS NULL then 0
		else c.IsIdentifierLinkedAtBank end) as bit) as IsIdentifierLinkedAtBank
		,cast((case when c.SendPriotiryVerification IS NULL then 0
				else c.SendPriotiryVerification end) as bit) as SendPriotiryVerification,
		(Case when c.BankVerificationStatusId IS NOT NULL 
			  Then (select top 1 s.Name from MDBankVerificationStatus s where s.BankVerificationStatusID = c.BankVerificationStatusId)
			  when c.BankVerificationStatusID2 IS NOT NULL then (select top 1 s.Name from MDBankVerificationStatus s where s.BankVerificationStatusID = c.BankVerificationStatusID2) 
			  else '' end)	AS BankVerificationStatusName,
		ISNULL((select top 1 s.Name from MDBankVerificationStatus s where s.BankVerificationStatusID = c.BankVerificationStatusID2),'') as BankVerificationStatusName2
	from LinkMasterBankAccount a
	inner join MasterSupplierIdentification b on a.MasterSupplierIdentificationID = b.MasterSupplierIdentificationID
	inner join MasterBankAccount c on c.MasterBankAccountID = a.MasterBankAccountID
	where b.SupplierNumber  = @SupplierNumber
END
GO

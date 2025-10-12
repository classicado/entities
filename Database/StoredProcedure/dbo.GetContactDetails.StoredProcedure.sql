USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetContactDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Phumudzo Mamphaga
-- Create date: 
-- Description:	
-- Usage: EXEC 
-- Usage: EXEC
-- =============================================
CREATE PROCEDURE [dbo].[GetContactDetails]
(
	@RequestContactID int,
	@MasterContactID int
)
AS
BEGIN
	SET NOCOUNT ON;
	declare @requestContactIDInt Int, @masterContactIDInt int, @IsLinkedFundingBankAccount Bit

IF(@RequestContactID > 0)
BEGIN
	--Get the master contact ID for the request
	SELECT
		@requestContactIDInt = @RequestContactID,
		@masterContactIDInt = MasterContactID,
		@IsLinkedFundingBankAccount = 0
	FROM
		RequestContact
	WHERE
		RequestContactID = @RequestContactID

	--Check if the contact is linked to a bank account
	if EXISTS(SELECT 1 from LinkRequestBankAccountContacts LRC
				INNER JOIN RequestBankAccount RB on RB.RequestBankAccountID = LRC.RequestBankAccountID
				INNER JOIN LinkRequestSupplierBankAccount LRSB ON LRSB.RequestBankAccountID = RB.RequestBankAccountID
				INNER JOIN LinkRequestSupplier LRS on LRS.RequestSupplierIdentificationID = LRSB.RequestSupplierIdentificationID
				INNER JOIN Request R on R.RequestID = LRS.RequestID
	WHERE ((RequestContactID = @requestContactIDInt AND @requestContactIDInt <> 0) OR (MasterContactID = @masterContactIDInt AND @masterContactIDInt <> 0))
	AND ReceiveFundingPartnerOTP = 1 AND R.RequestStateID <> 5)
	BEGIN
		SET @IsLinkedFundingBankAccount = 1
	END
	if EXISTS(SELECT 1 from LinkMasterBankAccountContacts
	WHERE (MasterContactID = @masterContactIDInt AND @masterContactIDInt <> 0)
	AND ReceiveFundingPartnerOTP = 1)
	BEGIN
		SET @IsLinkedFundingBankAccount = 1
	END

	SELECT DISTINCT
		RC.RequestContactID ContactID,
		IsPreferred,
		IsPrivate,
		RC.Name,
		RC.Surname,
		EmailAddress,
		RC.TelephoneNumber,
		RC.CellphoneNumber,
		RC.FaxNumber,
		(SELECT STUFF( (SELECT ',' + mdcontype.Name
						  FROM LinkRequestContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.RequestContactID = RC.RequestContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, '')) ContactType,
		ISNULL(mdit.IDTypeID,0) IDTypeID,
		mdit.Name IDType,
		RC.SAIDNumber,
		RC.ForeignIDNumber,
		RC.ForeignPassportNumber,
		RC.WorkPermit,
		PreferredCommunicationMethodID,
		ISNULL(RC.IsActive,0) IsActive,
		ISNULL(PreferCellphone,0) PreferCellphone,
		ISNULL(PreferEmail,0) PreferEmail,
		ISNULL(PreferTelephone,0) PreferTelephone,
		ISNULL(PreferFax,0) PreferFax,
		ISNULL(PreferPostal,0) PreferPostal,
		ISNULL(PreferSMS,0) PreferSMS,
		RC.TollFreeNumber,
		RC.WebsiteAddress,
		RC.CreatedUserID,
		RC.CreatedDate,
		CONCAT(CD1.Name, ' ', CD1.Surname) CreatedBy,
		RC.EditUserID,
		CONCAT(CD2.Name, ' ', CD2.Surname) EditUser,
		RC.EditDate,
		ISNULL(MasterContactID,0) MasterContactID,
		rc.RequestContactID,
		LRSC.RequestSupplierIdentificationID SupplierIdentificationID,
		RSI.MasterSupplierIdentificationID,
		'Request' [Source],	
		mdrs.Name RequestState,
		rd.RequestID,
		RC.CSDUser,
		isnull(LRCU.UserID,0) UserID,
		ISNULL(RC.FundingPartnerLegalName, '') AS FundingPartnerLegalName,
		(SELECT Top (1) OTP FROM UserOTP otpf 
		   inner join   LinkRequestContactUser lrc on lrc.UserID = otpf.UserID AND lrc.RequestContactID = rc.RequestContactID
		   WHERE  otpf.[MDOTPTypeID] = 2 )  as FundingPartnerOTP,
		ISNULL(RC.[SubmitDate], '1900/01/01') [SubmitDate],
		@IsLinkedFundingBankAccount AS IsLinkedFundingBankAccount
	FROM
		RequestContact RC WITH(NOLOCK)
		LEFT JOIN MDIDType mdit WITH(NOLOCK) ON mdit.IDTypeID = RC.IDTypeID
		LEFT JOIN LinkRequestContactType lrct WITH (NOLOCK) ON lrct.RequestContactID = RC.RequestContactID
		JOIN MDContactType mdct WITH(NOLOCK) ON mdct.ContactTypeID = lrct.ContactTypeID
		JOIN LinkRequestSupplierContact LRSC WITH(NOLOCK) ON LRSC.RequestContactID = RC.RequestContactID
		JOIN RequestSupplierIdentification RSI WITH(NOLOCK) ON RSI.RequestSupplierIdentificationID = LRSC.RequestSupplierIdentificationID
		JOIN LinkRequestContact lrc WITH(NOLOCK) ON lrc.RequestContactID = rc.RequestContactID
		JOIN RequestDetail rd WITH(NOLOCK) ON rd.RequestDetailID = lrc.RequestDetailID
		JOIN MDRequestState mdrs WITH(NOLOCK) ON mdrs.RequestStateID = rd.RequestStateID
		LEFT JOIN LinkRequestContactUser LRCU WITH(NOLOCK) ON LRCU.RequestContactID = RC.RequestContactID
		JOIN ContactDetails CD1 WITH(NOLOCK) ON CD1.UserID = RC.CreatedUserID
		JOIN ContactDetails CD2 WITH(NOLOCK) ON CD2.UserID = RC.EditUserID
	WHERE
		RC.RequestContactID = @RequestContactID
END ELSE IF (@MasterContactID > 0)
BEGIN
	--Get the master contact ID for the request
	SELECT
		@requestContactIDInt = @RequestContactID,
		@masterContactIDInt = MasterContactID,
		@IsLinkedFundingBankAccount = 0
	FROM
		MasterContact
	WHERE
		MasterContactID = @MasterContactID

	--Check if the contact is linked to a bank account
	if EXISTS(SELECT 1 from LinkRequestBankAccountContacts LRC
				INNER JOIN RequestBankAccount RB on RB.RequestBankAccountID = LRC.RequestBankAccountID
				INNER JOIN LinkRequestSupplierBankAccount LRSB ON LRSB.RequestBankAccountID = RB.RequestBankAccountID
				INNER JOIN LinkRequestSupplier LRS on LRS.RequestSupplierIdentificationID = LRSB.RequestSupplierIdentificationID
				INNER JOIN Request R on R.RequestID = LRS.RequestID
	WHERE ((RequestContactID = @requestContactIDInt AND @requestContactIDInt <> 0) OR (MasterContactID = @masterContactIDInt AND @masterContactIDInt <> 0))
	AND ReceiveFundingPartnerOTP = 1 AND R.RequestStateID <> 5)
	BEGIN
		SET @IsLinkedFundingBankAccount = 1
	END
	if EXISTS(SELECT 1 from LinkMasterBankAccountContacts
	WHERE (MasterContactID = @masterContactIDInt AND @masterContactIDInt <> 0)
	AND ReceiveFundingPartnerOTP = 1)
	BEGIN
		SET @IsLinkedFundingBankAccount = 1
	END

	SELECT DISTINCT
		MC.MasterContactID ContactID,
		IsPreferred,
		IsPrivate,
		MC.Name,
		MC.Surname,
		MC.EmailAddress,
		MC.TelephoneNumber,
		MC.CellphoneNumber,
		MC.FaxNumber,
		(SELECT STUFF( (SELECT ',' + mdcontype.Name
						  FROM LinkMasterContactType reqcontype WITH(NOLOCK)
						  JOIN dbo.MDContactType mdcontype WITH(NOLOCK) ON mdcontype.ContactTypeID = reqcontype.ContactTypeID
						 WHERE reqcontype.MasterContactID = mc.MasterContactID
						 GROUP BY mdcontype.Name
						 ORDER BY mdcontype.Name
					   FOR XML PATH('')), 1, 1, ''))  ContactType,
		ISNULL(mdit.IDTypeID,0) IDTypeID,
		mdit.Name IDType,
		MC.SAIDNumber,
		MC.ForeignIDNumber,
		MC.ForeignPassportNumber,
		MC.WorkPermit,
		PreferredCommunicationMethodID,
		ISNULL(MC.IsActive,0) IsActive,
		ISNULL(PreferCellphone,0) PreferCellphone,
		ISNULL(PreferEmail,0) PreferEmail,
		ISNULL(PreferTelephone,0) PreferTelephone,
		ISNULL(PreferFax,0) PreferFax,
		ISNULL(PreferPostal,0) PreferPostal,
		ISNULL(PreferSMS,0) PreferSMS,
		MC.TollFreeNumber,
		MC.WebsiteAddress,
		MC.CreatedUserID,
		MC.CreatedDate,
		CONCAT(CD1.Name, ' ', CD1.Surname) CreatedBy,
		MC.EditUserID,
		CONCAT(CD2.Name, ' ', CD2.Surname) EditUser,
		MC.EditDate,
		MC.MasterContactID,
		0 RequestContactID,
		LMSC.MasterSupplierID SupplierIdentificationID,
		LMSC.MasterSupplierID MasterSupplierIdentifactionID,
		'Master' [Source],
		iif(MC.IsActive = 1, 'Active', 'InActive') RequestState,
		0 RequestID,
		MC.CSDUser,
		isnull(LMCU.UserID,0) UserID,
		ISNULL(MC.FundingPartnerLegalName, '') AS FundingPartnerLegalName,
		(SELECT Top (1) OTP FROM UserOTP otpf 
		   inner join   LinkMasterContactUser lmc on lmc.UserID = otpf.UserID AND lmc.MasterContactID = mc.MasterContactID
		   WHERE  otpf.[MDOTPTypeID] = 2 ) AS FundingPartnerOTP,
		'1900-01-01 00:00:00' AS [SubmitDate],
		@IsLinkedFundingBankAccount AS IsLinkedFundingBankAccount
	FROM
		MasterContact MC WITH(NOLOCK)
		LEFT JOIN MDIDType mdit WITH(NOLOCK) ON mdit.IDTypeID = MC.IDTypeID
		LEFT JOIN LinkMasterContactType lrct WITH (NOLOCK) ON lrct.MasterContactID = MC.MasterContactID
		JOIN MDContactType mdct WITH(NOLOCK) ON mdct.ContactTypeID = lrct.ContactTypeID
		JOIN LinkMasterSupplierContact LMSC WITH(NOLOCK) ON LMSC.MasterContactID = MC.MasterContactID
		LEFT JOIN LinkMasterContactUser LMCU WITH(NOLOCK) ON LMCU.MasterContactID = MC.MasterContactID
		JOIN ContactDetails CD1 WITH(NOLOCK) ON CD1.UserID = MC.CreatedUserID
		JOIN ContactDetails CD2 WITH(NOLOCK) ON CD2.UserID = MC.EditUserID
	WHERE
		MC.MasterContactID = @MasterContactID

END
END
GO

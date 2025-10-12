USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[InsertRFQLogBatch]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create   PROCEDURE [dbo].[InsertRFQLogBatch]
	@RFQLogData dbo.RFQLogTableType READONLY
AS
BEGIN
	INSERT INTO [dbo].[RFQLog] (
		RFQID,
		OOSPublisherID,
		OOsRFQCode,
		CSDRFQCode,
		Title,
		RFQDistributorUserID,
		GeneralInformation,
		StartDate,
		ClosingDate,
		CreatedUserID,
		CreatedDate,
		EditUserID,
		EditDate,
		Deleted,
		EnquiryEmail,
		MDRFQStatusID,
		MDRFQCancellationReasonID,
		InvitedSupplierCount,
		RFQFilesCount,
		ValidityDate,
		MDRFQAuthoriserStatusID,
		AuthorisedBy,
		AuthorisedDate
	)
	SELECT 
		RFQID,
		OOSPublisherID,
		OOsRFQCode,
		CSDRFQCode,
		Title,
		RFQDistributorUserID,
		GeneralInformation,
		StartDate,
		ClosingDate,
		CreatedUserID,
		CreatedDate,
		EditUserID,
		EditDate,
		Deleted,
		EnquiryEmail,
		MDRFQStatusID,
		MDRFQCancellationReasonID,
		InvitedSupplierCount,
		RFQFilesCount,
		ValidityDate,
		MDRFQAuthoriserStatusID,
		AuthorisedBy,
		AuthorisedDate
	FROM @RFQLogData;
END
GO

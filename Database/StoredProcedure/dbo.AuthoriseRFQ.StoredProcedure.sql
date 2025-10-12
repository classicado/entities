USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AuthoriseRFQ]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Chesa Mmako
-- Create date: 2022-02-14
-- Description:	Create supplier restriction
-- Usage:		EXEC [dbo].[AuthoriseSupplierRestriction]
-- =============================================
CREATE PROCEDURE [dbo].[AuthoriseRFQ]
	@CSDRFQCode uniqueidentifier
   ,@Comment  VARCHAR(500)
   ,@ReasonForRejection int
   ,@Approved bit
   ,@Rejected bit
   ,@Revise bit
   ,@CreatedUserID int
AS
BEGIN
    SET NOCOUNT ON;

		BEGIN TRANSACTION;

		Declare @RFQCurrentStatus varchar(500);
		Declare @RFQID int;
		select @RFQID = RFQID from RFQ where CSDRFQCode = @CSDRFQCode

		select @RFQCurrentStatus = s.EventCode from RFQ r
		INNER JOIN MDRFQStatus s on r.MDRFQStatusID = s.MDRFQStatusID
		where r.CSDRFQCode = @CSDRFQCode

		IF @Approved = 1
		BEGIN
			IF @RFQCurrentStatus = 'Status_Created'
			BEGIN
				Update RFQ
				set MDRFQStatusID = ( Select MDRFQStatusID
									  From MDRFQStatus
									  Where EventCode = 'Status_Authorised'),
					EditDate = GETDATE(),
					EditUserID = @CreatedUserID,
					AuthorisedDate = GETDATE(),
					AuthorisedBy = @CreatedUserID
				Where CSDRFQCode = @CSDRFQCode

				--INSERT Log entry for audit purposes 
				INSERT INTO [dbo].[RFQLog] 
				( 
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID],
					[InvitedSupplierCount],
					[RFQFilesCount]
				)
				SELECT  
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID], 
					(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID),
					(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0)  
				FROM    [dbo].[RFQ] where RFQID = @RFQID

			END
			IF @RFQCurrentStatus = 'Status_Cancelled'
			BEGIN
				Update RFQ
				set MDRFQAuthoriserStatusID = ( Select MDRFQAuthoriserStatusID
									  From MDRFQAuthoriserStatus
									  Where EventCode = 'CANCELLATION_AUTHORISED'),
					EditDate = GETDATE(),
					EditUserID = @CreatedUserID,
					AuthorisedDate = GETDATE(),
					AuthorisedBy = @CreatedUserID
				Where CSDRFQCode = @CSDRFQCode

				--INSERT Log entry for audit purposes 
				INSERT INTO [dbo].[RFQLog] 
				( 
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID],
					[InvitedSupplierCount],
					[RFQFilesCount]
				)
				SELECT  
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID], 
					(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID),
					(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0)  
				FROM    [dbo].[RFQ] where RFQID = @RFQID
			END
		END

		IF @Rejected = 1
		BEGIN
		  	IF @RFQCurrentStatus = 'Status_Created'
			BEGIN
				Update RFQ
				set MDRFQStatusID = ( Select MDRFQStatusID
									  From MDRFQStatus
									  Where EventCode = 'Rejected'),
					EditDate = GETDATE(),
					EditUserID = @CreatedUserID,
					MDRFQAuthoriserStatusID = null,
					AuthorisedDate = GETDATE(),
					AuthorisedBy = @CreatedUserID,
					MDRFQCancellationReasonID = @ReasonForRejection
				Where CSDRFQCode = @CSDRFQCode

				--INSERT Log entry for audit purposes 
				INSERT INTO [dbo].[RFQLog] 
				( 
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID],
					[InvitedSupplierCount],
					[RFQFilesCount]
				)
				SELECT  
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID], 
					(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID),
					(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0)  
				FROM    [dbo].[RFQ] where RFQID = @RFQID
			END
			IF @RFQCurrentStatus = 'Status_Cancelled'
			BEGIN
				-- set status to rejected
				Update RFQ
				set MDRFQStatusID = ( Select MDRFQStatusID
									  From MDRFQStatus
									  Where EventCode = 'Rejected'),
					EditDate = GETDATE(),
					EditUserID = @CreatedUserID,
					MDRFQAuthoriserStatusID = null,
					AuthorisedDate = GETDATE(),
					AuthorisedBy = @CreatedUserID
				Where CSDRFQCode = @CSDRFQCode

				--INSERT Log entry for audit purposes 
				INSERT INTO [dbo].[RFQLog] 
				( 
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID],
					[InvitedSupplierCount],
					[RFQFilesCount]
				)
				SELECT  
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID], 
					(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID),
					(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0)  
				FROM    [dbo].[RFQ] where RFQID = @RFQID

				-- set status to open
				Update RFQ
				set MDRFQStatusID = ( Select MDRFQStatusID
									  From MDRFQStatus
									  Where EventCode = 'Status_Open'),
					EditDate = GETDATE(),
					EditUserID = @CreatedUserID,
					MDRFQAuthoriserStatusID = null,
					AuthorisedDate = GETDATE(),
					AuthorisedBy = @CreatedUserID
				Where CSDRFQCode = @CSDRFQCode

				--INSERT Log entry for audit purposes 
				INSERT INTO [dbo].[RFQLog] 
				( 
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID],
					[InvitedSupplierCount],
					[RFQFilesCount]
				)
				SELECT  
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID], 
					(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID),
					(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0)  
				FROM    [dbo].[RFQ] where RFQID = @RFQID

			END
		END

		IF @Revise = 1
		BEGIN
				Update RFQ
				set MDRFQStatusID = ( Select MDRFQStatusID
									  From MDRFQStatus
									  Where EventCode = 'Status_Revise'),
					EditDate = GETDATE(),
					EditUserID = @CreatedUserID,
					MDRFQAuthoriserStatusID = null,
					AuthorisedDate = GETDATE(),
					AuthorisedBy = @CreatedUserID
				Where CSDRFQCode = @CSDRFQCode

				--INSERT Log entry for audit purposes 
				INSERT INTO [dbo].[RFQLog] 
				( 
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID],
					[InvitedSupplierCount],
					[RFQFilesCount]
				)
				SELECT  
					RFQID,
					[OOSPublisherID],
					[OOsRFQCode],
					[CSDRFQCode],
					[Title],
					[RFQDistributorUserID],
					[GeneralInformation],
					[StartDate],
					[ClosingDate],
					[ValidityDate],
					[CreatedUserID],
					[CreatedDate],
					[EditUserID],
					[EditDate],
					[Deleted],
					[EnquiryEmail],
					[MDRFQStatusID],
					[MDRFQCancellationReasonID], 
					(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID),
					(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0)  
				FROM    [dbo].[RFQ] where RFQID = @RFQID
		END

			IF(@Comment IS NOT NULL)
	BEGIN
		INSERT INTO [dbo].[RFQComment]
           ([CreatedUserId]
           ,[CreatedDate]
           ,[EditUserID]
           ,[EditDate]
           ,[IsActive]
           ,[Deleted]
           ,[Comment]
           ,[CSDRFQCode])
     VALUES
           (@CreatedUserID
           ,GETDATE()
           ,NULL
           ,NULL
           ,1
           ,0
           ,@Comment
           ,@CSDRFQCode)
	END

		COMMIT TRANSACTION;
END
GO

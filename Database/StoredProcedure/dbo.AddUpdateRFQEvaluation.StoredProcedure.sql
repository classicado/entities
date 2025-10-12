USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRFQEvaluation]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ==========================================================================
-- Author	   : Phumudzo Mamphaga
-- Create date : 2022-09-28
-- Description : Update the AddUpdateRFQ and add new column
-- Usage	   : [dbo].[AddUpdateRFQ]
-- ==========================================================================
CREATE PROCEDURE [dbo].[AddUpdateRFQEvaluation]
(
    @RFQAwardingFileID int,
	@RFQID int,
    @OOSPublisherID int,
    @OOsRFQCode varchar(500),
    @CSDRFQCode uniqueidentifier,
    @Title varchar(225),
    @RFQDistributorUserID int,
    @GeneralInformation varchar(500),
    @StartDate datetime,
    @ClosingDate datetime,
    @ValidityDate datetime,
    @CreatedUserID int,
    @CreatedDate datetime,
    @EditUserID int,
    @EditDate datetime,
    @Deleted bit,
	@EnquiryEmail varchar(255), 
    @RFQIDOut int Output,
	@CSDRFQCodeOut uniqueidentifier Output,
	@MDRFQStatusID int = NULL,
	@MDRFQCancellationReasonID int,
	@Comment varchar(max),
	@PreferentialPointsID int = 0
    
)
AS
	BEGIN
		SET NOCOUNT ON;

	--Check to insert
	IF(@RFQID = 0)
		BEGIN

		INSERT INTO [dbo].[RFQEvaluation]
		(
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
			[PreferentialPointsID]
		)
		VALUES
		(
			@OOSPublisherID,
			@OOsRFQCode,
			NEWID(),
			@Title,
			@RFQDistributorUserID,
			@GeneralInformation,
			@StartDate,
			@ClosingDate,
			@ValidityDate,
			@CreatedUserID,
			GETDATE(),
			@EditUserID,
			GETDATE(),
			@Deleted,
			@EnquiryEmail,
			@MDRFQStatusID,
			@MDRFQCancellationReasonID,
			@PreferentialPointsID    
		)

		SET @RFQIDOut = SCOPE_IDENTITY()
		SET @CSDRFQCodeOut = (select top 1  [CSDRFQCode] from [dbo].[RFQ] where RFQID = @RFQIDOut)

		------Link rfq to the creator's assigned workflow groups Ids
		INSERT LinkRFQWorkflowGroup (RFQID, WorkflowGroupId)
		select distinct @RFQIDOut,g.WorkflowGroupId 
		from LinkOrganOfStateRoleWorkflowGroup g
		where UserId = @CreatedUserID

		-----------------------------------

		END
	ELSE
		BEGIN

			UPDATE [dbo].[RFQEvaluation]
			SET
				[OOSPublisherID] = @OOSPublisherID,
				[OOsRFQCode] = @OOsRFQCode,
				[CSDRFQCode] = @CSDRFQCode,
				[Title] = @Title,
				[RFQDistributorUserID] = @RFQDistributorUserID,
				[GeneralInformation] = @GeneralInformation,
				[StartDate] = @StartDate,
				[ClosingDate] = @ClosingDate,
				[ValidityDate] = @ValidityDate,
				[CreatedUserID] = @CreatedUserID, 
				[EditUserID] = @EditUserID,
				[EditDate] = GETDATE(),
				[Deleted] = @Deleted,
				[EnquiryEmail] = @EnquiryEmail,
				[MDRFQStatusID] =  ISNULL(@MDRFQStatusID,MDRFQStatusID) ,
				[MDRFQCancellationReasonID] = @MDRFQCancellationReasonID,
				[PreferentialPointsID] = @PreferentialPointsID
			WHERE
				RFQID = @RFQID
    

			SET @RFQIDOut = @RFQID
			SET @CSDRFQCodeOut = (select top 1  [CSDRFQCode] from [dbo].[RFQ] where RFQID = @RFQIDOut)

		END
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
           (@EditUserID
           ,GETDATE()
           ,NULL
           ,NULL
           ,1
           ,0
           ,@Comment
           ,@CSDRFQCode)
	END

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
	[RFQFilesCount],
	[PreferentialPointsID]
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
	(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID or lr.RFQID = @RFQIDOut),
	(select count(*) from RFQFile f where (f.RFQID = @RFQID or f.RFQID = @RFQIDOut) and f.Deleted = 0),
	@PreferentialPointsID
FROM    [dbo].[RFQ] where RFQID = @RFQID or RFQID = @RFQIDOut
GO

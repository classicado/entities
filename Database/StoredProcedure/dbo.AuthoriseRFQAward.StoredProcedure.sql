USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AuthoriseRFQAward]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 
-- Description:	
-- Usage: EXEC 
-- Usage: EXEC
-- =============================================
CREATE PROCEDURE [dbo].[AuthoriseRFQAward]
   @CSDRFQCode uniqueidentifier,
   @EditUserID int,
   @Approve bit,
   @Revise bit,
   @Comment varchar(Max),
   @SendNotification bit = null
AS
BEGIN

	BEGIN TRANSACTION [Tran1]

		BEGIN TRY

			Declare @RFQCurrentStatus varchar(500);
			Declare @MDRFQAuthoriserStatusID int;
			Declare @RFQID int;

			select @RFQCurrentStatus = s.EventCode, @RFQID = r.RFQID from RFQ r
			INNER JOIN MDRFQStatus s on r.MDRFQStatusID = s.MDRFQStatusID
			where r.CSDRFQCode = @CSDRFQCode

			-- Set RFQ status
			IF (@Approve = 1)
				BEGIN
				   IF @RFQCurrentStatus = 'Status_Awarded' --select  * from MDRFQStatus
				   BEGIN
						select @MDRFQAuthoriserStatusID = MDRFQAuthoriserStatusID from [MDRFQAuthoriserStatus] where EventCode = 'AWARD_AUTHORISED';
			  
						Update RFQ
							Set 
								SendNotification = @SendNotification,
								MDRFQAuthoriserStatusID = @MDRFQAuthoriserStatusID,
								AuthorisedDate = GETDATE(),
								AuthorisedBy = @EditUserID,
								EditDate = @EditUserID
						where CSDRFQCode = @CSDRFQCode;

						Update LinkSupplierRFQ
						set DateEmailSentOnAwarded = GETDATE()
						where RFQID = @RFQID
						and Awarded = 1
						And ResponseReceived = 1

				   END

				   IF @RFQCurrentStatus = 'Status_NotAwarded'
				   BEGIN
						select @MDRFQAuthoriserStatusID = MDRFQAuthoriserStatusID from [MDRFQAuthoriserStatus] where EventCode = 'NOT_AWARDED_AUTHORISED';
			  
						Update RFQ
							Set 
								SendNotification = @SendNotification,
								MDRFQAuthoriserStatusID = @MDRFQAuthoriserStatusID,
								AuthorisedDate = GETDATE(),
								AuthorisedBy = @EditUserID,
								EditDate = @EditUserID
						  where CSDRFQCode = @CSDRFQCode;

						Update LinkSupplierRFQ
						set DateEmailSentOnNotAwarded = GETDATE()
						where RFQID = @RFQID
						and Awarded = 0
						and ResponseReceived = 1

				   END

				END
			ELSE
				BEGIN
					Update RFQ
						Set MDRFQAuthoriserStatusID = null,
						SendNotification = @SendNotification,
						EditDate = GETDATE(),
						EditUserID = @EditUserID,
						MDRFQStatusID = 4
					where CSDRFQCode = @CSDRFQCode;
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
						[ValidityDate],
						[MDRFQAuthoriserStatusID],
						[AuthorisedBy],
						AuthorisedDate
					)
					SELECT top 1 
						RFQID,
						[OOSPublisherID],
						[OOsRFQCode],
						[CSDRFQCode],
						[Title],
						[RFQDistributorUserID],
						[GeneralInformation],
						[StartDate],
						[ClosingDate],
						[CreatedUserID],
						[CreatedDate],
						@EditUserID,
						GETDATE(),
						[Deleted],
						[EnquiryEmail],
						[MDRFQStatusID],
						[MDRFQCancellationReasonID],
						(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID),
						(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0),
						[ValidityDate],
						[MDRFQAuthoriserStatusID],
						@EditUserID,
						GETDATE()
					FROM [dbo].[RFQ] where RFQID = @RFQID
					
					-- Add comment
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

			 COMMIT TRANSACTION [Tran1]

	  END TRY
	  BEGIN CATCH

		  ROLLBACK TRANSACTION [Tran1]

	  END CATCH
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AwardRFQAndSuppliers]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Award RFQ And Suppliers

-- Altered by Hlayiseka Makaringi
--Description to accomodate the details report split of section and reading the statuses
-- =============================================
CREATE   PROCEDURE [dbo].[AwardRFQAndSuppliers]
   @TempTable AS dbo.SupplierAwarding READONLY,
   @CSDRFQCode uniqueidentifier,
   @RFQAwarded bit,
   @MDRFQCancellationReasonID int,
   @SendNotification bit = null,
   @EditUserID int,
   @Comment varchar(Max)
AS
BEGIN

	BEGIN TRANSACTION [Tran1]

		BEGIN TRY

								--INSERT Log entry to LinkSupplierRFQLog for audit purposes  

					INSERT INTO [dbo].[LinkSupplierRFQLog] 
					( 
	                   [LinkSupplierRFQID],
	                   [RFQID],  
	                   MasterSupplierIdentificationID,
                   	   MDSupplierRFQStatusID,

	                   CreatedUserID,
	                   CreatedDate,
	                   EditUserID,
	                   EditDate,
	                   Deleted,
	 
	                   [SearchUserID],
	                   [RowNumber],
	                   [SearchDateTime], 
	                   [SupplierNumber],
	                   [LegalName],
	                   [TradingName],
	                   [Name],
	                   [Surname],
	                   [EmailAddress],
	                   [CellphoneNumber],
					   [RFQAwarded],
	                   [Awarded],
	                   [PriceQuoted],
					   [ResponseReceived],
					   [ReasonForNoResponseID]
					)
					SELECT
	                   LSR.[LinkSupplierRFQID],
	                   LSR.[RFQID],  
	                   MasterSupplierIdentificationID,
  	                   MDSupplierRFQStatusID,

	                   LSR.CreatedUserID,
	                   LSR.CreatedDate,
	                   LSR.EditUserID,
	                   GETDATE(),
	                   LSR.Deleted,
	 
	                   [SearchUserID],
	                   [RowNumber],
	                   [SearchDateTime], 
	                   TT.[SupplierNumber],
	                   [LegalName],
	                   [TradingName],
	                   [Name],
	                   [Surname],
	                   [EmailAddress],
	                   [CellphoneNumber],
					   @RFQAwarded,
	                   TT.[AwardedTo],
	                   TT.[PriceQuoted],
					   TT.[ResponceReceived],
					   [ReasonForNoResponseID]
					FROM [dbo].[LinkSupplierRFQ] LSR
					inner join @TempTable TT ON TT.SupplierNumber = LSR.SupplierNumber
					inner join RFQ r on r.RFQID = LSR.RFQID
				    and r.CSDRFQCode = @CSDRFQCode
					AND ((TT.AwardedTo <> LSR.Awarded OR LSR.Awarded IS NULL)
						  OR (TT.PriceQuoted <> LSR.PriceQuoted OR LSR.PriceQuoted IS NULL )
						  OR (TT.ResponceReceived <> ResponceReceived OR ResponceReceived IS NULL)
					)
					AND (LSR.UnInvited = 0 or LSR.UnInvited IS NULL)

			-- Find and ovverrite existing awarded supplier
			IF EXISTS(
						select l.SupplierNumber
						from 
							@TempTable l
						where 
						 l.AwardedTo = 1 or @RFQAwarded = 0)
			BEGIN

				Update l
				set l.Awarded = 0
				from 
					LinkSupplierRFQ l
					inner join RFQ r on r.RFQID = l.RFQID
				where r.CSDRFQCode = @CSDRFQCode
				and l.Awarded = 1

				Declare @SupplierAwardedTo bit;
				Declare @SupplierNumber varchar(20);
				Declare @DateEmailSentOnAwarded datetime;
				Declare @NotifyUser bit;

				select Top 1 @SupplierAwardedTo = TT.AwardedTo, @SupplierNumber = TT.SupplierNumber, @DateEmailSentOnAwarded = TT.DateEmailSentOnAwarded 
				from 
					LinkSupplierRFQ S
					inner join @TempTable TT ON TT.SupplierNumber = S.SupplierNumber
					inner join RFQ r on r.RFQID = S.RFQID
					Where TT.AwardedTo = 1
				    and r.CSDRFQCode = @CSDRFQCode

			    IF Exists(Select top 1 r.RoleID from LinkUserRole l
					inner join UserRole r on r.RoleID = l.RoleID
					where r.EventCode = 'ROLE_OOS_RFQ_DISTRIBUTOR'
					and l.UserID = 3270)
				BEGIN
					SET @DateEmailSentOnAwarded = NULL;
				END

				Update S
				set s.Awarded = @SupplierAwardedTo,
					--s.DateEmailSentOnAwarded = @DateEmailSentOnAwarded,
					s.EditDate = GETDATE()
				from 
					LinkSupplierRFQ S
					inner join @TempTable TT ON TT.SupplierNumber = S.SupplierNumber
					inner join RFQ r on r.RFQID = S.RFQID
					Where TT.AwardedTo = 1
				    and r.CSDRFQCode = @CSDRFQCode
					--AND S.SupplierNumber = @SupplierNumber

				Update RFQ
				set MDRFQAuthoriserStatusID = null
				where CSDRFQCode = @CSDRFQCode

							--Save awarded Supplier compliance status
				  DECLARE @RFQID_ int = (select RFQID from RFQ where CSDRFQCode = @CSDRFQCode)
				INSERT INTO [dbo].[SupplierAwardComplianceStatus]
				(
				[IsTaxStatusValid]
				,[TaxLastValidationDate]
				,[IsGovEmp]
				,[GovEmpLastValidationDate]
				,[IsSupplierRestricted]
				,[TaxVerificationRespond]
				,[SupplierNumber]
				,[RestrictedSupplierLastValidationDate]
				,[IsActive]
				,[Deleted]
				,[CreatedUserID]
				,[CreatedDate]
				,[MasterBBBEEDetailsID]
				,[BBBEEStatusID]
				,[PossibleCollusionCount]
				,[BBBEELevelOfContribution]
				,[BBBEELastValidationDate]
				,RestrictedDirectorLastValidationDate
				,[RFQID], [IsDirectorRestricted])
				select 
				(select top 1 cast(mt.IsValidCertificate as bit) 
				from LinkMasterSupplierTax lmst
				inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
				inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
				Where msii.SupplierNumber = s.SupplierNumber
				order by mt.LastValidationDate desc) as TaxStatus,
				(select top 1 mt.LastValidationDate
				from LinkMasterSupplierTax lmst
				inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
				inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
				Where msii.SupplierNumber = s.SupplierNumber
				order by mt.LastValidationDate desc) as LastValidationDate,
				--(SELECT TOP 1  CASE WHEN MSFa.[Value] IS NULL THEN 0 ELSE MSFa.[Value] END 
				--FROM [dbo].[MasterSupplierFlag] MSFa WITH(NOLOCK)
				--INNER JOIN [dbo].[MDSupplierFlag] MDF WITH(NOLOCK)
				--ON MSFa.SupplierFlagTypeID = MDF.SupplierFlagID
				--AND MSFa.SubsetID = 6 AND MSFa.SupplierFlagTypeID = 1
				--Where MSFa.MasterSubsetID in (select a.MasterOwnershipID from MasterOwnership a
				--							inner join LinkMasterSupplierOwnership b on a.MasterOwnershipID = b.MasterOwnershipID
				--							inner join MasterSupplierIdentification c on c.MasterSupplierIdentificationID = b.MasterSupplierID
				--							where c.SupplierNumber = s.SupplierNumber)
				--AND MSFa.Value = 1) as IsGovEmp,
				dbo.IsGovEmployee(s.SupplierNumber) as IsGovEmp,	
				GETDATE() as GovEmpLastValidationDate,
				dbo.IsRestrictedSupplier(s.SupplierNumber) as IsSupplierRestricted,			
				--(select top 1 Case when SupplierNumber = s.SupplierNumber Then 1 ELSE 0 END
				--	from supplierrestriction
				--	where SupplierNumber = s.SupplierNumber
				--	and IsActive = 1) as IsSupplierRestricted,
				(select top 1 mt.ValidationResponse
				from LinkMasterSupplierTax lmst
				inner join MasterTax mt on lmst.MasterTaxID=mt.MasterTaxID
				inner join MasterSupplierIdentification msii on msii.MasterSupplierIdentificationID = lmst.MasterSupplierID
				Where msii.SupplierNumber = s.SupplierNumber
				order by mt.LastValidationDate desc) as TaxValidationResponseMsg,
				tt.SupplierNumber,
				GETDATE() as LastValidationDate,
				--(select B.LastValidationDate 
				--	FROM
				--		[dbo].[MasterSupplierIdentification] A WITH (NOLOCK)
				--		INNER JOIN [dbo].[MasterSupplierDetail] B WITH (NOLOCK) ON B.[MasterSupplierIdentificationID] = A.[MasterSupplierIdentificationID] 
				--	WHERE B.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID) as LastValidationDate,
				1,
				0,
				@EditUserID,
				GETDATE(),
				(SELECT top 1 MBD.[MasterBBBEEDetailsID]   
				FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID)
			AND MBD.CertificateTypeID <> 4 	) as MasterBBBEEDetailsID,
			(SELECT top 1 MBD.[BBBEEStatusID]   
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID)
			AND MBD.CertificateTypeID <> 4 	) as BBBEEStatusID,
		   [dbo].[CheckDirectPossibleDirectorCollusion](tt.SupplierNumber, 0) as PossibleCollusion,
			(SELECT top 1 MBD.BBBEEStatusLevelOfContributorID  
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID)
			AND MBD.CertificateTypeID <> 4 	) as BBBEELevelOfContribution,
			(SELECT top 1 MBD.LastValidationDate  
	        FROM
				LinkMasterSupplierBBBEEDetails LMSBD WITH(NOLOCK)
				INNER JOIN MasterBBBEEDetails MBD WITH(NOLOCK) ON LMSBD.MasterBBBEEDetailsID = MBD.MasterBBBEEDetailsID
				LEFT JOIN MDBBBEEVerificationRegulator VR WITH(NOLOCK) ON VR.BBBEEVerificationRegulatorID = MBD.BBBEEVerificationRegulatorID
				LEFT JOIN MDBBBEEStatusLevelOfContributor SLC WITH(NOLOCK) ON SLC.BBBEEStatusLevelOfContributorID = MBD.BBBEEStatusLevelOfContributorID
				LEFT JOIN MDBBBEEIRBARegisteredAuditors IRBA WITH(NOLOCK) ON IRBA.IRBARegisteredAuditorID = MBD.IRBARegisteredAuditorID
				LEFT JOIN MDBBBEESANASVerificationAgencies SANAS WITH(NOLOCK) ON SANAS.SanasVerificationAgencyID = MBD.SANASAccreditedAgencyID
				LEFT JOIN MDBBBEESectorCharter SC WITH(NOLOCK) ON SC.SectorCharterID = MBD.SectorCharterID
				LEFT JOIN MDBBBEESectorCharter SSC WITH(NOLOCK) ON SSC.SectorCharterID = MBD.SubSectorCharterID
				LEFT JOIN MDBBBEECertificateType CT WITH(NOLOCK) ON CT.CertificateTypeID = MBD.CertificateTypeID
				LEFT JOIN MDBBBEEValidationStatus VS WITH(NOLOCK) ON MBD.ValidationStatusID = VS.MDBBBEEValidationStatusID
			WHERE
				(LMSBD.MasterSupplierIdentificationID = s.MasterSupplierIdentificationID)
			AND MBD.CertificateTypeID <> 4 	) as BBBEELastValidationDate,
			GETDATE(),
			@RFQID_, dbo.IsAnyDirectorRestricted(S.SupplierNumber)
			from
			MasterSupplierIdentification s
			inner join @TempTable tt on s.SupplierNumber = tt.SupplierNumber
			where tt.AwardedTo = 1

			END

			-- Set RFQ status
			IF (@RFQAwarded = 1)
				BEGIN
				   Declare @AwardedStatus int;
				   select @AwardedStatus = MDRFQStatusID from MDRFQStatus where EventCode = 'Status_Awarded';
			  
					Update RFQ
						Set MDRFQStatusID = @AwardedStatus, SendNotification = @SendNotification,
							MDRFQAuthoriserStatusID = null
					where CSDRFQCode = @CSDRFQCode;
				END
			ELSE
				BEGIN
				   Declare @NotAwardedStatus int;
				   select @NotAwardedStatus = MDRFQStatusID from MDRFQStatus where EventCode = 'Status_NotAwarded';
			  
					Update RFQ
						Set MDRFQStatusID = @NotAwardedStatus, SendNotification = @SendNotification,
							MDRFQAuthoriserStatusID = null
					where CSDRFQCode = @CSDRFQCode;
				END


			-- Update ResponseReceived
			UPDATE
				LS
			SET
				LS.ResponseReceived = TT.ResponceReceived
			FROM
				LinkSupplierRFQ LS 
				INNER JOIN RFQ R ON R.RFQID = LS.RFQID
				INNER JOIN @TempTable TT ON TT.SupplierNumber = LS.SupplierNumber
			Where R.CSDRFQCode = @CSDRFQCode

			-- Update AwardedTo
			UPDATE
				LS
			SET
				LS.Awarded = TT.AwardedTo
			FROM
				LinkSupplierRFQ LS 
				INNER JOIN RFQ R ON R.RFQID = LS.RFQID
				INNER JOIN @TempTable TT ON TT.SupplierNumber = LS.SupplierNumber
			Where R.CSDRFQCode = @CSDRFQCode


			-- Update PriceQuoted
			UPDATE
				LS
			SET
				LS.PriceQuoted = TT.PriceQuoted
			FROM
				LinkSupplierRFQ LS 
				INNER JOIN RFQ R ON R.RFQID = LS.RFQID
				INNER JOIN @TempTable TT ON TT.SupplierNumber = LS.SupplierNumber
			Where R.CSDRFQCode = @CSDRFQCode


			-- Set RFQ award date
			IF EXISTS(
						Select RFQID 
						from RFQ
						where CSDRFQCode = @CSDRFQCode
						AND AwardDate IS NULL
					 )
			BEGIN
				UPDATE RFQ
				SET AwardDate = GETDATE()
				where CSDRFQCode = @CSDRFQCode
				AND AwardDate IS NULL
			END

			-- Set RFQ Cancellation reason
			IF (@MDRFQCancellationReasonID > 0)
				BEGIN
					UPDATE RFQ
					SET MDRFQCancellationReasonID = @MDRFQCancellationReasonID
					where CSDRFQCode = @CSDRFQCode
				END
			ELSE
			   BEGIN
					UPDATE RFQ
					SET MDRFQCancellationReasonID = NULL
					where CSDRFQCode = @CSDRFQCode
				END


				  DECLARE @RFQID int = (select RFQID from RFQ where CSDRFQCode = @CSDRFQCode)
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
						[ValidityDate]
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
						(select count(*) from LinkSupplierRFQ lr where lr.RFQID = @RFQID AND (lr.UnInvited = 0 or lr.UnInvited IS NULL)),
						(select count(*) from RFQFile f where f.RFQID = @RFQID and f.Deleted = 0),
						[ValidityDate]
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

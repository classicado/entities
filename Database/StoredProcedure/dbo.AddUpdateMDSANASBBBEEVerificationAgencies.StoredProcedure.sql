USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSANASBBBEEVerificationAgencies]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Inserts or updates a RFQ
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSANASBBBEEVerificationAgencies]
(
    @SanasVerificationAgencyID int,
    @Name varchar(100),
    @Code varchar(10),
    @VerificationRegulator varchar(10),
    @IsActive bit,
	@TFSTaskNumber int,
	@SanasVerificationAgencyIDOut int Output,
	@CodeOut varchar Output
)
AS
	BEGIN
		SET NOCOUNT ON;

	--Check to insert
	IF(@SanasVerificationAgencyID = 0)
		BEGIN

		INSERT INTO [dbo].[MDSANASBBBEEVerificationAgency]
		(
			[Name],
			[Code],
			[VerificationRegulator],
			[IsActive],
			[TFSTaskNumber]
		)
		VALUES
		(
             @Name,
             @Code,
             @VerificationRegulator,
             @IsActive,
			 @TFSTaskNumber
		)

		SET @SanasVerificationAgencyIDOut = SCOPE_IDENTITY()
		SET @CodeOut = (select top 1  [Code] from [dbo].[MDSANASBBBEEVerificationAgency] where SANASBBBEEVerificationAgencyID = @SanasVerificationAgencyIDOut)

		END
	ELSE
		BEGIN

			UPDATE [dbo].[MDSANASBBBEEVerificationAgency]
			SET
			[Name] = @Name,
			[Code] = @Code,
			[VerificationRegulator] = @VerificationRegulator,
			[IsActive] = @IsActive,
			[TFSTaskNumber] = @TFSTaskNumber
			WHERE
				SANASBBBEEVerificationAgencyID = @SanasVerificationAgencyID
    

			SET @SanasVerificationAgencyIDOut = @SanasVerificationAgencyID
			SET @CodeOut = (select top 1  [Code] from [dbo].[MDSANASBBBEEVerificationAgency] where SANASBBBEEVerificationAgencyID = @SanasVerificationAgencyIDOut)

		END
	END

GO

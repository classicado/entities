USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDBBBEESANASVerificationAgencies]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date:
-- Description:	Inserts or updates a RFQ
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDBBBEESANASVerificationAgencies]
(
    @SanasVerificationAgencyID int,
    @Name varchar(100),
    @Code varchar(10),
    @Status varchar(10),
    @IsActive bit,
    @EffectiveDate datetime,  
	@TFSTaskNumber varchar(100),
	@SanasVerificationAgencyIDOut int Output,
	@CodeOut varchar Output
)
AS
	BEGIN
		SET NOCOUNT ON;

	--Check to insert
	IF(@SanasVerificationAgencyID = 0)
		BEGIN

		INSERT INTO [dbo].[MDBBBEESANASVerificationAgencies]
		(
			[Name],
			[Code],
			[Status],
			[IsActive],
			[EffectiveDate],
			[TFSTaskNumber]
		)
		VALUES
		(
             @Name,
             @Code,
             @Status,
             @IsActive,
             @EffectiveDate,
			 @TFSTaskNumber
    
		)

		SET @SanasVerificationAgencyIDOut = SCOPE_IDENTITY()
		SET @CodeOut = (select top 1  [Code] from [dbo].[MDBBBEESANASVerificationAgencies] where SanasVerificationAgencyID = @SanasVerificationAgencyIDOut)

		END
	ELSE
		BEGIN

			UPDATE [dbo].[MDBBBEESANASVerificationAgencies]
			SET
			[Name] = @Name,
			[Code] = @Code,
			[Status] = @Status,
			[IsActive] = @IsActive,
			[EffectiveDate] = @EffectiveDate,
			[TFSTaskNumber] = @TFSTaskNumber
			WHERE
				SanasVerificationAgencyID = @SanasVerificationAgencyID
    

			SET @SanasVerificationAgencyIDOut = @SanasVerificationAgencyID
			SET @CodeOut = (select top 1  [Code] from [dbo].[MDBBBEESANASVerificationAgencies] where SanasVerificationAgencyID = @SanasVerificationAgencyIDOut)

		END
	END

GO

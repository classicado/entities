USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckUserExists]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Dezi van Vuuren
-- Create date:
-- Description:	Selects the details for the specified User
-- =============================================
CREATE PROCEDURE [dbo].[CheckUserExists]
(
	@Email Varchar(500),
	@IDTypeID INT,
	@SAIDNumber Varchar(500),
	@ForeignIDNumber Varchar(500),
	@ForeignPassportNumber Varchar(500),
	@CellphoneNumber Varchar(50),
	@UserExists BIT OUTPUT,
	@DupEmail BIT OUTPUT,
	@DupSAID BIT OUTPUT,
	@DupFID BIT OUTPUT,
	@DupFPass BIT OUTPUT,
	@DupCell BIT OUTPUT
)
AS
BEGIN
	SET NOCOUNT ON;
	DECLARE @IDType Varchar(500);

	SET @IDType = ISNULL((SELECT top 1 Code FROM MDIDType WITH(NOLOCK) WHERE IDTypeID = @IDTypeID), '');
	
	SET @UserExists = 0;
	SET @DupEmail = 0;
	SET @DupSAID = 0;
	SET @DupFID = 0;
	SET @DupFPass = 0;
	SET @DupCell = 0;

	IF (EXISTS(SELECT 1 FROM [ContactDetails] C WITH(NOLOCK) WHERE C.Email = @Email) AND @Email <> '')
	BEGIN
		SET @UserExists = 1;
		SET @DupEmail = 1;
	END

	IF (EXISTS(SELECT 1 FROM [ContactDetails] C WITH(NOLOCK) WHERE C.CellphoneNumber = @CellphoneNumber) AND @CellphoneNumber <> '' AND @UserExists = 0) --If email doesn't exists check cell number
	BEGIN
		SET @UserExists = 1;
		SET @DupCell = 1;
	END

	IF (@UserExists = 0 AND @IDType <> '' AND @IDType is not null AND @IDTypeID <> 0) -- Cell doesn't exist, now check ID Number for uniqueness
	BEGIN
		IF @IDType = '001' --South African Identification Number
		BEGIN
			IF EXISTS(SELECT 1 FROM [ContactDetails] C WITH(NOLOCK) WHERE C.SAIDNumber = @SAIDNumber AND @SAIDNumber <> '')
			BEGIN
				SET @UserExists = 1;
				SET @DupSAID = 1;
			END
		END
		ELSE IF @IDType = '002' --Foreign Identification Number
		BEGIN
			IF EXISTS(SELECT 1 FROM [ContactDetails] C WITH(NOLOCK) WHERE C.ForeignIDNumber = @ForeignIDNumber AND @ForeignIDNumber <> '')
			BEGIN
				SET @UserExists = 1;
				SET @DupFID = 1;
			END		
		END
		ELSE IF @IDType = '003' --Foreign Passport Number
		BEGIN
			IF EXISTS(SELECT 1 FROM [ContactDetails] C WITH(NOLOCK) WHERE C.ForeignPassportNumber = @ForeignPassportNumber AND @ForeignPassportNumber <> '')
			BEGIN
				SET @UserExists = 1;
				SET @DupFPass = 1;
			END		
		END	
	END
END



GO

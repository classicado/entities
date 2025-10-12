USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDProvincialContacts]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDProvincialContacts
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDProvincialContacts]
(
    @ProvincialContactID int,
    @ProvinceID int,
    @Name varchar(350),
    @Email varchar(50),
    @TelephoneNumber varchar(50),
    @FaxNumber varchar(50),
    @CellphoneNumber varchar(50),
    @Description varchar(250),
    @EffectiveDate datetime,
    @IsActive bit,
    @ProvincialContactIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@ProvincialContactID = 0)
BEGIN

INSERT INTO [dbo].[MDProvincialContacts]
(
    [ProvinceID],
    [Name],
    [Email],
    [TelephoneNumber],
    [FaxNumber],
    [CellphoneNumber],
    [Description],
    [EffectiveDate],
    [IsActive]
    
)
VALUES
(
    @ProvinceID,
    @Name,
    @Email,
    @TelephoneNumber,
    @FaxNumber,
    @CellphoneNumber,
    @Description,
    @EffectiveDate,
    @IsActive
    
)

SET @ProvincialContactIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MDProvincialContacts]
SET
    [ProvinceID] = @ProvinceID,
    [Name] = @Name,
    [Email] = @Email,
    [TelephoneNumber] = @TelephoneNumber,
    [FaxNumber] = @FaxNumber,
    [CellphoneNumber] = @CellphoneNumber,
    [Description] = @Description,
    [EffectiveDate] = @EffectiveDate,
    [IsActive] = @IsActive
    
WHERE
    ProvincialContactID = @ProvincialContactID
    

SET @ProvincialContactIDOut = @ProvincialContactID

END
END

GO

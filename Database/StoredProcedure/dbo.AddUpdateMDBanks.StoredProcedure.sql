USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDBanks]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDBanks
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDBanks]
(
    @BankID int,
    @Name varchar(250),
    @Code varchar(10),
    @IsActive bit,
    @EffectiveDate datetime,
    @DefaultBranchCode varchar(50),
    @BankIDOut int Output,
    @ShortCode Varchar(50),
	@RequiredMaxLenth Int
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@BankID = 0)
BEGIN

INSERT INTO [dbo].[MDBanks]
(
    [Name],
    [Code],
    [IsActive],
    [EffectiveDate],
    [DefaultBranchCode],
    [ShortCode],
	[RequiredMaxLenth]
)
VALUES
(
    @Name,
    @Code,
    @IsActive,
    @EffectiveDate,
    @DefaultBranchCode,
    @ShortCode,
	@RequiredMaxLenth
)

SET @BankIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MDBanks]
SET
    [Name] = @Name,
    [Code] = @Code,
    [IsActive] = @IsActive,
    [EffectiveDate] = @EffectiveDate,
    [DefaultBranchCode] = @DefaultBranchCode,
    [ShortCode] = @ShortCode,
	[RequiredMaxLenth] = @RequiredMaxLenth
WHERE
    BankID = @BankID
    

SET @BankIDOut = @BankID

END
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDBankVerificationResponse]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDBankVerificationResponse
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDBankVerificationResponse]
(
    @BankVerificationResponseID int,
    @Name varchar(100),
    @Code varchar(10),
    @IsActive bit,
    @EffectiveDate datetime,
    @BankVerificationResponseIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@BankVerificationResponseID = 0)
BEGIN

INSERT INTO [dbo].[MDBankVerificationResponse]
(
    [Name],
    [Code],
    [IsActive],
    [EffectiveDate]
    
)
VALUES
(
    @Name,
    @Code,
    @IsActive,
    @EffectiveDate
    
)

SET @BankVerificationResponseIDOut = SCOPE_IDENTITY()


END
ELSE
BEGIN

UPDATE [dbo].[MDBankVerificationResponse]
SET
    [Name] = @Name,
    [Code] = @Code,
    [IsActive] = @IsActive,
    [EffectiveDate] = @EffectiveDate
    
WHERE
    BankVerificationResponseID = @BankVerificationResponseID
    

SET @BankVerificationResponseIDOut = @BankVerificationResponseID

END
END

GO

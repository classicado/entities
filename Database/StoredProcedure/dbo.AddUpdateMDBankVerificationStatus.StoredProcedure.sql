USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDBankVerificationStatus]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDBankVerificationStatus
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDBankVerificationStatus]
(
    @BankVerificationStatusID int,
    @Name varchar(100),
    @Description varchar(500),
    @IsActive bit,
    @EffectiveDate datetime,
    @EventCode varchar(500),
    @BankVerificationStatusIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@BankVerificationStatusID = 0)
BEGIN

INSERT INTO [dbo].[MDBankVerificationStatus]
(
    [Name],
    [Description],
    [IsActive],
    [EffectiveDate],
    [EventCode]
    
)
VALUES
(
    @Name,
    @Description,
    @IsActive,
    @EffectiveDate,
    @EventCode
    
)

SET @BankVerificationStatusIDOut = SCOPE_IDENTITY()


END
ELSE
BEGIN

UPDATE [dbo].[MDBankVerificationStatus]
SET
    [Name] = @Name,
    [Description] = @Description,
    [IsActive] = @IsActive,
    [EffectiveDate] = @EffectiveDate,
    [EventCode] = @EventCode
    
WHERE
    BankVerificationStatusID = @BankVerificationStatusID
    

SET @BankVerificationStatusIDOut = @BankVerificationStatusID

END
END

GO

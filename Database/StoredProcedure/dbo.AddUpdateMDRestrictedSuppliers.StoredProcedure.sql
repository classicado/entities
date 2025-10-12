USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDRestrictedSuppliers]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDRestrictedSuppliers
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDRestrictedSuppliers]
(
    @RestrictedSupplierID int,
    @Name varchar(50),
    @Code varchar(5),
    @IdentificationNumber varchar(20),
    @Reason varchar(50),
    @PeriodFrom DateTime,
    @PeriodTo DateTime,
    @AuthorisedBy varchar(50),
    @IsActive bit,
    @EffectiveDate datetime,
    @RestrictedSupplierIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RestrictedSupplierID = 0)
BEGIN

INSERT INTO [dbo].[MDRestrictedSuppliers]
(
    [Name],
    [Code],
    [IdentificationNumber],
    [Reason],
    [PeriodFrom],
    [PeriodTo],
    [AuthorisedBy],
    [IsActive],
    [EffectiveDate]
    
)
VALUES
(
    @Name,
    @Code,
    @IdentificationNumber,
    @Reason,
    @PeriodFrom,
    @PeriodTo,
    @AuthorisedBy,
    @IsActive,
    @EffectiveDate
    
)

SET @RestrictedSupplierIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MDRestrictedSuppliers]
SET
    [Name] = @Name,
    [Code] = @Code,
    [IdentificationNumber] = @IdentificationNumber,
    [Reason] = @Reason,
    [PeriodFrom] = @PeriodFrom,
    [PeriodTo] = @PeriodTo,
    [AuthorisedBy] = @AuthorisedBy,
    [IsActive] = @IsActive,
    [EffectiveDate] = @EffectiveDate
    
WHERE
    RestrictedSupplierID = @RestrictedSupplierID
    

SET @RestrictedSupplierIDOut = @RestrictedSupplierID

END
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSupplierState]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDSupplierState
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSupplierState]
(
    @SupplierStateID int,
    @Name varchar(200),
    @Code varchar(10),
    @EventCode varchar(500),
    @IsActive bit,
    @EffectiveDate datetime,
    @SupplierStateIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@SupplierStateID = 0)
BEGIN

INSERT INTO [dbo].[MDSupplierState]
(
	[SupplierStateID],
    [Name],
    [Code],
    [EventCode],
    [IsActive],
    [EffectiveDate]
    
)
VALUES
(
	@SupplierStateID,
    @Name,
    @Code,
    @EventCode,
    @IsActive,
    @EffectiveDate
    
)

SET @SupplierStateIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MDSupplierState]
SET
    [Name] = @Name,
    [Code] = @Code,
    [EventCode] = @EventCode,
    [IsActive] = @IsActive,
    [EffectiveDate] = @EffectiveDate
    
WHERE
    SupplierStateID = @SupplierStateID
    

SET @SupplierStateIDOut = @SupplierStateID

END
END
GO

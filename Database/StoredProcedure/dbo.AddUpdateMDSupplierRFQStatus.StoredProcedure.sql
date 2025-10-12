USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSupplierRFQStatus]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a MDSupplierRFQStatus
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSupplierRFQStatus]
(
    @MDSupplierRFQStatusID int,
    @Name varchar(500),
    @IsActive bit,
    @Code varchar(10),
    @EffectiveDate datetime,
    @EventCode varchar(500),
    @MDSupplierRFQStatusIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@MDSupplierRFQStatusID = 0)
BEGIN

INSERT INTO [dbo].[MDSupplierRFQStatus]
(
    [Name],
    [IsActive],
    [Code],
    [EffectiveDate],
    [EventCode]
    
)
VALUES
(
    @Name,
    @IsActive,
    @Code,
    @EffectiveDate,
    @EventCode
    
)

SET @MDSupplierRFQStatusIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MDSupplierRFQStatus]
SET
    [Name] = @Name,
    [IsActive] = @IsActive,
    [Code] = @Code,
    [EffectiveDate] = @EffectiveDate,
    [EventCode] = @EventCode
    
WHERE
    MDSupplierRFQStatusID = @MDSupplierRFQStatusID
    

SET @MDSupplierRFQStatusIDOut = @MDSupplierRFQStatusID

END
END
GO

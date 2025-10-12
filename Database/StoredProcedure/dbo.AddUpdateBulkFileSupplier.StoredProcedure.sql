USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateBulkFileSupplier]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a BulkFileSupplier
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateBulkFileSupplier]
(
    @BulkFileSupplierID int,
    @BulkFileID int,
    @MasterSupplierIdentificationID int,
    @SupplierNumber varchar(11),
    @SupplierEditDate datetime,
    @BulkFileSupplierIDOut int Output
    
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@BulkFileSupplierID = 0)
BEGIN

INSERT INTO [dbo].[BulkFileSupplier]
(
    [BulkFileID],
    [MasterSupplierIdentificationID],
    [SupplierNumber],
    [SupplierEditDate]
    
)
VALUES
(
    @BulkFileID,
    @MasterSupplierIdentificationID,
    @SupplierNumber,
    @SupplierEditDate
    
)

SET @BulkFileSupplierIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[BulkFileSupplier]
SET
    [BulkFileID] = @BulkFileID,
    [MasterSupplierIdentificationID] = @MasterSupplierIdentificationID,
    [SupplierNumber] = @SupplierNumber,
    [SupplierEditDate] = @SupplierEditDate
    
WHERE
    BulkFileSupplierID = @BulkFileSupplierID
    

SET @BulkFileSupplierIDOut = @BulkFileSupplierID

END
END
GO

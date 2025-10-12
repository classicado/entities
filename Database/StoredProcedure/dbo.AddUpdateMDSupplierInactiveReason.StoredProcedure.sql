USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSupplierInactiveReason]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDSupplierInactiveReason
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSupplierInactiveReason]
(
@SupplierInactiveReasonID int,
@Name varchar(50),
@SupplierInactiveReasonIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@SupplierInactiveReasonID = 0)
BEGIN

INSERT INTO [dbo].[MDSupplierInactiveReason]
(
    [Name]
    
)
VALUES
(
    @Name
    
)

SET @SupplierInactiveReasonIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MDSupplierInactiveReason]
SET
    [Name] = @Name
    
WHERE
    SupplierInactiveReasonID = @SupplierInactiveReasonID

SET @SupplierInactiveReasonIDOut = @SupplierInactiveReasonID
END
END

GO

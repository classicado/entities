USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateServiceControllers]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a ServiceControllers
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateServiceControllers]
(
@ServiceControllerID int,
@ControllerName varchar(500),
@ServiceControllerIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@ServiceControllerID = 0)
BEGIN

INSERT INTO [dbo].[ServiceControllers]
(
    [ControllerName]
    
)
VALUES
(
    @ControllerName
    
)

SET @ServiceControllerIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[ServiceControllers]
SET
    [ControllerName] = @ControllerName
    
WHERE
    ServiceControllerID = @ServiceControllerID

SET @ServiceControllerIDOut = @ServiceControllerID
END
END

GO

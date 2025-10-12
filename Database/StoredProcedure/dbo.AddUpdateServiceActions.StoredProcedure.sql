USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateServiceActions]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a ServiceActions
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateServiceActions]
(
@ServiceActionID int,
@ActionName varchar(500),
@ServiceActionIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@ServiceActionID = 0)
BEGIN

INSERT INTO [dbo].[ServiceActions]
(
    [ActionName]
    
)
VALUES
(
    @ActionName
    
)

SET @ServiceActionIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[ServiceActions]
SET
    [ActionName] = @ActionName
    
WHERE
    ServiceActionID = @ServiceActionID

SET @ServiceActionIDOut = @ServiceActionID
END
END

GO

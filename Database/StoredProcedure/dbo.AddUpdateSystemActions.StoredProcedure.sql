USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSystemActions]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a SystemActions
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSystemActions]
(
@SystemActionID int,
@Name varchar(50),
@EventCode varchar(500),
@SystemActionIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@SystemActionID = 0)
BEGIN

INSERT INTO [dbo].[SystemActions]
(
    [Name],
    [EventCode]
    
)
VALUES
(
    @Name,
    @EventCode
    
)

SET @SystemActionIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[SystemActions]
SET
    [Name] = @Name,
    [EventCode] = @EventCode
    
WHERE
    SystemActionID = @SystemActionID

SET @SystemActionIDOut = @SystemActionID
END
END

GO

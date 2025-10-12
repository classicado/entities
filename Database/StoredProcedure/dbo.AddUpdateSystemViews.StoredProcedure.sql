USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSystemViews]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a SystemViews
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSystemViews]
(
@SystemViewID int,
@Name varchar(50),
@Description varchar(500),
@EventCode varchar(500),
@SystemViewIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@SystemViewID = 0)
BEGIN

INSERT INTO [dbo].[SystemViews]
(
    [Name],
    [Description],
    [EventCode]
    
)
VALUES
(
    @Name,
    @Description,
    @EventCode
    
)

SET @SystemViewIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[SystemViews]
SET
    [Name] = @Name,
    [Description] = @Description,
    [EventCode] = @EventCode
    
WHERE
    SystemViewID = @SystemViewID

SET @SystemViewIDOut = @SystemViewID
END
END


GO

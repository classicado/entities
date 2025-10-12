USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDRequestAction]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDRequestAction
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDRequestAction]
(
@RequestActionID int,
@Name varchar(50),
@Description varchar(250),
@RequestActionIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RequestActionID = 0)
BEGIN

INSERT INTO [dbo].[MDRequestAction]
(
    [Name],
    [Description]
    
)
VALUES
(
    @Name,
    @Description
    
)

SET @RequestActionIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MDRequestAction]
SET
    [Name] = @Name,
    [Description] = @Description
    
WHERE
    RequestActionID = @RequestActionID

SET @RequestActionIDOut = @RequestActionID
END
END

GO

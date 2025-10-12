USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDRequestState]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDRequestState
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDRequestState]
(
@RequestStateID int,
@Name varchar(50),
@Description varchar(250),
@RequestStateIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RequestStateID = 0)
BEGIN

INSERT INTO [dbo].[MDRequestState]
(
    [Name],
    [Description]
    
)
VALUES
(
    @Name,
    @Description
    
)

SET @RequestStateIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MDRequestState]
SET
    [Name] = @Name,
    [Description] = @Description
    
WHERE
    RequestStateID = @RequestStateID

SET @RequestStateIDOut = @RequestStateID
END
END

GO

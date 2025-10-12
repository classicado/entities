USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestSubset]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestSubset
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestSubset]
(
@RequestSubsetID int,
@Name varchar(50),
@RequestSubsetIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@RequestSubsetID = 0)
BEGIN

INSERT INTO [dbo].[RequestSubset]
(
    [Name]
    
)
VALUES
(
    @Name
    
)

SET @RequestSubsetIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[RequestSubset]
SET
    [Name] = @Name
    
WHERE
    RequestSubsetID = @RequestSubsetID

SET @RequestSubsetIDOut = @RequestSubsetID
END
END

GO

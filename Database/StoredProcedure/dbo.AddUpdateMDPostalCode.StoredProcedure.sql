USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDPostalCode]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a MDPostalCode
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDPostalCode]
(
@PostalCodeID int,
@Name varchar(50),
@PostalCodeIDOut int Output
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF(@PostalCodeID = 0)
BEGIN

INSERT INTO [dbo].[MDPostalCode]
(
    [Name]
    
)
VALUES
(
    @Name
    
)

SET @PostalCodeIDOut = SCOPE_IDENTITY()

END
ELSE
BEGIN

UPDATE [dbo].[MDPostalCode]
SET
    [Name] = @Name
    
WHERE
    PostalCodeID = @PostalCodeID

SET @PostalCodeIDOut = @PostalCodeID
END
END

GO

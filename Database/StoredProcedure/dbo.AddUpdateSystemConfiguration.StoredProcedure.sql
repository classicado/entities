USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateSystemConfiguration]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a SystemConfiguration
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateSystemConfiguration]
(
@Key varchar(250),
@Value varchar(250)
)
AS
BEGIN
	SET NOCOUNT ON;

--Check to insert
IF NOT EXISTS (SELECT 1 FROM [SystemConfiguration] WITH(NOLOCK) WHERE [Key] = @Key)
BEGIN

INSERT INTO [dbo].[SystemConfiguration]
(
    [Key],
    [Value]
    
)
VALUES
(
    @Key,
    @Value
    
)

END
ELSE
BEGIN

UPDATE [dbo].[SystemConfiguration]
SET
    [Value] = @Value
    
WHERE
   [Key] = @Key

END
END

GO

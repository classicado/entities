USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSystemConfiguration]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified SystemConfiguration
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSystemConfiguration]
(
	@Key Varchar(250)
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM SystemConfiguration
    WHERE [Key] = @Key

END

GO

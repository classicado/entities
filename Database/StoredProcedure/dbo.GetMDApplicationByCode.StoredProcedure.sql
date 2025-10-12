USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDApplicationByCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--=============================================
-- Author:		Abram Mmako
-- Description:	Get MDApplication By Code
-- =============================================
CREATE PROCEDURE [dbo].[GetMDApplicationByCode]
(
	@Code VARCHAR(500)
)
AS
BEGIN
        SET NOCOUNT ON;

		SELECT Code
		FROM [dbo].[MDApplications]
        WHERE [IsActive] = 1
		AND MDApplicationCode = @Code
END
GO

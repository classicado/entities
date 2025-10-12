USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDAccreditationClassList]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDAccreditationClassList]
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	select
		AccreditationClassID,
		Name,
		Description,
		Code,
		IsActive,
		EffectiveDate
	FROM
		MDAccreditationClass
	WHERE
		IsActive = 1
		AND GETDATE() > EffectiveDate
END
GO

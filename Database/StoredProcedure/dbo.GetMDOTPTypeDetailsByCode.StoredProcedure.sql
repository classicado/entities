USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDOTPTypeDetailsByCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDOTPTypeDetailsByCode]
(
	@EventCode Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SELECT
		MDOTPTypeID,
		Name,
		Code,
		IsActive,
		EffectiveDate,
		EventCode
	FROM
		MDOTPType
	WHERE
		EventCode = @EventCode
END
GO

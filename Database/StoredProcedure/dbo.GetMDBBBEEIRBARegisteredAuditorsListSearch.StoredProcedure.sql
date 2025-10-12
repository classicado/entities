USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEEIRBARegisteredAuditorsListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all MDBBBEEIRBARegisteredAuditors for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEEIRBARegisteredAuditorsListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;

	SET @SearchValue = ISNULL(@SearchValue, '')

	SELECT
        [IRBARegisteredAuditorID],
        [AuditFirm],
        [AuditorName],
        [IRBANumber],
        [PracticeNumber],
        [Code],
        [IsActive],
        [EffectiveDate]
        
	FROM
        [MDBBBEEIRBARegisteredAuditors]
	WHERE
		(
			[AuditorName] Like '%' + @SearchValue + '%'
		)
		AND IsActive = 1
END
GO

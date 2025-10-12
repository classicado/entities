USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCommunicationTypeListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCommunicationTypeListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

	SEt @SearchValue = ISNULL(@SearchValue, '')

    Select
		CommunicationTypeID,
		Name,
		IsActive,
		Code,
		EffectiveDate,
		EventCode
	FROM
		MDCommunicationType
	WHERE
		(
			Name like '%' + @SearchValue + '%'
		)
		AND IsActive = 1
		AND getdate() > EffectiveDate

END
GO

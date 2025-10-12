USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDCommunicationTypeDetailsByCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDCommunicationTypeDetailsByCode]
(
	@EventCode Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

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
		EventCode = @EventCode

END
GO

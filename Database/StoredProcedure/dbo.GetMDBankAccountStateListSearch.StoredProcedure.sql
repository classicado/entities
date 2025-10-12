USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBankAccountStateListSearch]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBankAccountStateListSearch]
(
	@SearchValue Varchar(500)
)
AS
BEGIN
	SET NOCOUNT ON;
	set transaction isolation level read uncommitted;

	SET @SearchValue = ISNULL(@SearchValue, '')

    SELECT
		BankAccountStateID,
		Name,
		Code,
		EventCode,
		IsActive,
		EffectiveDate
	FROM
		MDBankAccountState
	where
		([Name] LIKE '%' + @SearchValue + '%') 
		AND [IsActive] = 1 
		AND [EffectiveDate] < GETDATE()
END

GO

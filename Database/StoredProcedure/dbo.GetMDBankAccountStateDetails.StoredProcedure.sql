USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBankAccountStateDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBankAccountStateDetails]
(
	@BankAccountStateID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	set transaction isolation level read uncommitted;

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
		BankAccountStateID = @BankAccountStateID
END

GO

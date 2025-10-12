USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBanksDetailsByShortCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBanksDetailsByShortCode]
(
	@ShortCode Varchar(50)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    -- Insert statements for procedure here
	SELECT top 1
		BankID
		,Name
		,Code
		,IsActive
		,EffectiveDate
		,DefaultBranchCode
		,ShortCode
		,RequiredMaxLenth
	From
		MDBanks
	Where
		ShortCode = @ShortCode
	Order by
		DefaultBranchCode desc, BankID
END
GO

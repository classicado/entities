USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierMasterRecordsRequireReverificationPagingForSupplierOoSIDNoAgainstMD]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- exec GetSupplierMasterRecordsRequireReverificationPaging 100, 20
-- =============================================
CREATE PROCEDURE [dbo].[GetSupplierMasterRecordsRequireReverificationPagingForSupplierOoSIDNoAgainstMD]
(
	@Skip Int = 0,
	@Top Int = 20
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	SET transaction isolation level read uncommitted;

	Select
		SupplierNumber,
		SecurityNumber,
		LastValidationDate,
		VerifyCIPCDir,
		VerifyTax,
		VerifyRestrictedSupp,
		VerifyGovEmployee,
		VerifyCIPCEnt,
		VerifyOoS,
		VerifyAccreditations,
		VerifyDHA,
		VerifyCIPCBBBEEDetails
	from
		[SupplierMasterRecordsRequireReverificationForSupplierOoSIDNoAgainstMD]
    ORDER BY LastValidationDate desc
	  OFFSET @Skip ROWS 
	  FETCH NEXT @Top ROWS ONLY
END
GO

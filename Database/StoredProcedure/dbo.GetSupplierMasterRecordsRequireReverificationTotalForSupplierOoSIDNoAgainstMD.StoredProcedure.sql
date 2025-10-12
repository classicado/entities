USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSupplierMasterRecordsRequireReverificationTotalForSupplierOoSIDNoAgainstMD]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATe PROCEDURE [dbo].[GetSupplierMasterRecordsRequireReverificationTotalForSupplierOoSIDNoAgainstMD]
(
	@TotalRecords Int Output
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SET @TotalRecords = (select Count(1) from [SupplierMasterRecordsRequireReverificationForSupplierOoSIDNoAgainstMD])
END
GO

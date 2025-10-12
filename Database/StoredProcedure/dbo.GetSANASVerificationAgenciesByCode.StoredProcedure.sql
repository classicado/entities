USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSANASVerificationAgenciesByCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-29
-- Description:	Get accreditation body
-- =============================================
CREATE PROCEDURE [dbo].[GetSANASVerificationAgenciesByCode]
	-- Add the parameters for the stored procedure here
	@Code VARCHAR(100)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT
		 SanasVerificationAgencyID
		,Name
		,Code
		,Status
		,IsActive
		,EffectiveDate
		,TFSTaskNumber

	FROM [dbo].[MDBBBEESANASVerificationAgencies] WITH (NOLOCK)
	WHERE [Code] = @Code
END
GO

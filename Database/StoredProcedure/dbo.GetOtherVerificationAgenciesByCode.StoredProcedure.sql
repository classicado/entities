USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOtherVerificationAgenciesByCode]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Nhlamulo Shingange
-- Create date: 2016-06-29
-- Description:	Get Other Verification Agencies
-- =============================================
CREATE PROCEDURE [dbo].[GetOtherVerificationAgenciesByCode]
	-- Add the parameters for the stored procedure here
	@Code VARCHAR(100)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT
		 SANASBBBEEVerificationAgencyID
		,Name
		,Code
		,VerificationRegulator
		,IsActive
		,EffectiveDate
		,TFSTaskNumber
	FROM [dbo].[MDSANASBBBEEVerificationAgency] WITH (NOLOCK)
	WHERE [Code] = @Code
END

GO

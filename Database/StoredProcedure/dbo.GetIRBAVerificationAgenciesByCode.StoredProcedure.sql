USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetIRBAVerificationAgenciesByCode]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Kgaugelo Ledwaba
-- Create date: 2016-06-29
-- Description:	Get accreditation body
-- =============================================
CREATE PROCEDURE [dbo].[GetIRBAVerificationAgenciesByCode]
	-- Add the parameters for the stored procedure here
	@IRBANumber VARCHAR(100)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT 
		 IRBARegisteredAuditorID
		,AuditFirm
		,AuditorName
		,IRBANumber
		,PracticeNumber
		,Code
		,IsActive
		,EffectiveDate 
	FROM [dbo].[MDBBBEEIRBARegisteredAuditors] WITH (NOLOCK)
	WHERE [IRBANumber] = @IRBANumber
END

GO

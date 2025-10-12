USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckGMCCodeExists]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 2021-10-06
-- Description:	Check if there is an existing GMC ref number with the same GMC ref.
-- =============================================
CREATE PROCEDURE [dbo].[CheckGMCCodeExists]
	-- Add the parameters for the stored procedure here
	@GMCCode VARCHAR(200)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	DECLARE @GMCCodeExist BIT = 0;

	IF EXISTS (SELECT 1 FROM SupplierRestriction WITH(NOLOCK) WHERE Lower(GMCRefNumber) LIKE Lower(@GMCCode)
					AND Deleted = 0
					AND IsActive = 1)
		BEGIN
			SET @GMCCodeExist = 1
		END

	SELECT @GMCCodeExist GMCCodeExist
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[CheckDPSACodeExists]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 2021-10-06
-- Description:	Check if there is an existing government breakdown with the same DPSAdepartmentCode.
-- =============================================
CREATE PROCEDURE [dbo].[CheckDPSACodeExists]
	-- Add the parameters for the stored procedure here
	@DPSACode VARCHAR(10),
	@GovernmentTypeID INT = 0
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	DECLARE @DPSACodeExist BIT = 0;
    DECLARE @DPSAdepartmentCode VARCHAR(10);

	SELECT @DPSAdepartmentCode = DPSAdepartmentCode 
	FROM [dbo].[MDGovernmentType] WITH(NOLOCK)
	WHERE GovernmentTypeID = @GovernmentTypeID

	IF EXISTS (SELECT 1 FROM MDGovernmentType WITH(NOLOCK) WHERE Lower(DPSAdepartmentCode) LIKE Lower(@DPSACode))
		IF ISNULL(@DPSAdepartmentCode,'') != @DPSACode
		BEGIN
			SET @DPSACodeExist = 1
		END
	ELSE
		SET @DPSACodeExist = 0

	SELECT @DPSACodeExist DPSACodeExist
END

GO

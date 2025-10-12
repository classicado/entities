USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEEVerificationRegulatorDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBBBEEVerificationRegulator
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEEVerificationRegulatorDetails]
	@BBBEEVerificationRegulatorID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [BBBEEVerificationRegulatorID]
       ,[Code]
       ,[Name]
       ,[IsActive]
       ,[EffectiveDate]
	FROM
        [dbo].[MDBBBEEVerificationRegulator]  WITH(NOLOCK)
	WHERE
		[BBBEEVerificationRegulatorID] = @BBBEEVerificationRegulatorID
	ORDER BY [Name];
END


GO

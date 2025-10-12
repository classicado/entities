USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBankVerificationResponseDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBankVerificationResponse
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBankVerificationResponseDetails]
(
    @BankVerificationResponseID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [BankVerificationResponseID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate]
        
	FROM
        [MDBankVerificationResponse]
	WHERE
		BankVerificationResponseID = @BankVerificationResponseID
        
END

GO

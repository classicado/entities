USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBanksDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBanks
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBanksDetails]
(
    @BankID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [BankID],
        [Name],
        [Code],
        [IsActive],
        [EffectiveDate],
        [DefaultBranchCode],
        ShortCode,
		RequiredMaxLenth
	FROM
        [MDBanks]
	WHERE
		BankID = @BankID
        
END

GO

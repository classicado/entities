USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBBBEETotalAnnualTurnoverDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBBBEETotalAnnualTurnover
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBBBEETotalAnnualTurnoverDetails]
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [TotalAnnualTurnoverID],
		[Name],
		[Code],
		[Status],
		[IsActive],
		[EffectiveDate]
	FROM
        [MDBBBEETotalAnnualTurnover]
	WHERE
		IsActive = 1 AND Effectivedate < GETDATE()
        
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBankVerificationStatusDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBankVerificationStatus
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBankVerificationStatusDetails]
(
    @BankVerificationStatusID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [BankVerificationStatusID],
        [Name],
        [Description],
        [IsActive],
        [EffectiveDate],
        [EventCode]
        
	FROM
        [MDBankVerificationStatus]
	WHERE
		BankVerificationStatusID = @BankVerificationStatusID
        
END

GO

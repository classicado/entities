USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetGovernmentEmployeeVerificationDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified GovernmentEmployeeVerification
-- =============================================
CREATE PROCEDURE [dbo].[GetGovernmentEmployeeVerificationDetails]
(
    @GovernmentEmployeeVerificationID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        [GovernmentEmployeeVerificationID],
        [IdentificationNumber],
        [DepartmentName],
        [MDGovernmentEmployeeSystemSourceID],
        [CreatedDate],
        [EditDate]
        
	FROM
        [GovernmentEmployeeVerification]
	WHERE
		GovernmentEmployeeVerificationID = @GovernmentEmployeeVerificationID
        
END
GO

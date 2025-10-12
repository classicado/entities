USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetGovernmentEmployeeVerificationListByIDNumber]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all GovernmentEmployeeVerification for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetGovernmentEmployeeVerificationListByIDNumber]
(
	@IdentificationNumber Varchar(20)
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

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
		[IdentificationNumber] = @IdentificationNumber
	ORDER BY
		[DepartmentName]
END
GO

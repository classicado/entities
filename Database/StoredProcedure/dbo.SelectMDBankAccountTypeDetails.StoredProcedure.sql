USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SelectMDBankAccountTypeDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified MDBankAccountType
-- =============================================
CREATE PROCEDURE [dbo].[SelectMDBankAccountTypeDetails]
    @BankAccountTypeID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [BankAccountTypeID]
        ,[Name]
        ,[Description]
        ,[Code]
        ,[IsActive]
        ,[EffectiveDate]
    FROM
        [MDBankAccountType] WITH(NOLOCK)
    WHERE
        [BankAccountTypeID] = @BankAccountTypeID;
END

GO

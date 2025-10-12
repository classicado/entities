USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMDBankAccountTypeDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date:
-- Description:	Selects the details for the specified MDBankAccountType
-- =============================================
CREATE PROCEDURE [dbo].[GetMDBankAccountTypeDetails]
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
        [dbo].[MDBankAccountType] WITH(NOLOCK)
    WHERE
        [BankAccountTypeID] = @BankAccountTypeID
	ORDER BY Name;
END

GO

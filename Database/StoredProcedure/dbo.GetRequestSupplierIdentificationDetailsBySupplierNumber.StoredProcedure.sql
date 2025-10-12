USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestSupplierIdentificationDetailsBySupplierNumber]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestSupplierIdentification
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestSupplierIdentificationDetailsBySupplierNumber]
    @SupplierRequestNumber Varchar(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
	   [RequestSupplierIdentificationID]
	   ,[SupplierRequestNumber]
	   ,[SupplierNumber]
	   ,[SupplierInactiveReason]
	   ,[IsAssociated]
	   ,[IsActive]
	   ,[SupplierInactiveDate]
	   ,[CreateUserID]
	   ,[CreatedDate]
	   ,[EditUserID]
	   ,[EditDate]
	   ,[MasterSupplierIdentificationID]
	   ,[HaveBankAccount]
	   ,[SupplierStateID]
	   ,[TmpExpiryDate]
	   ,[TmpExtendReason]
	   ,ISNULL([SubmitDate], '1900/01/01') [SubmitDate]
    FROM [dbo].[RequestSupplierIdentification] WITH(NOLOCK)
    WHERE
        [SupplierRequestNumber] = @SupplierRequestNumber;
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetOpenRequestSupplierIdentificationDetailsByMasterID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestSupplierIdentification
-- =============================================
CREATE PROCEDURE [dbo].[GetOpenRequestSupplierIdentificationDetailsByMasterID]
    @MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

    SELECT
	   RSI.[RequestSupplierIdentificationID]
	   ,RSI.[SupplierRequestNumber]
	   ,RSI.[SupplierNumber]
	   ,RSI.[SupplierInactiveReason]
	   ,RSI.[IsAssociated]
	   ,RSI.[IsActive]
	   ,RSI.[SupplierInactiveDate]
	   ,RSI.[CreateUserID]
	   ,RSI.[CreatedDate]
	   ,RSI.[EditUserID]
	   ,RSI.[EditDate]
	   ,RSI.[MasterSupplierIdentificationID]
	   ,RSI.[HaveBankAccount]
	   ,RSI.[SupplierStateID]
	   ,RSI.[TmpExpiryDate]
	   ,RSI.[TmpExtendReason]
	   ,ISNULL(RSI.[SubmitDate], '1900/01/01') [SubmitDate]
    FROM [dbo].[RequestSupplierIdentification] RSI
		INNER JOIN LinkRequestSupplier LRS
			ON LRS.RequestSupplierIdentificationID = RSI.RequestSupplierIdentificationID
		INNER JOIN Request R
			ON R.RequestID = LRS.RequestID
			AND R.RequestStateID <> 5
    WHERE
        RSI.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
END

GO

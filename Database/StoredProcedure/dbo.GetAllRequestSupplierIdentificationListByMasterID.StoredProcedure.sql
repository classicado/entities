USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAllRequestSupplierIdentificationListByMasterID]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetAllRequestSupplierIdentificationListByMasterID]
    @MasterSupplierIdentificationID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        RSI.[RequestSupplierIdentificationID]
        ,RSI.[SupplierRequestNumber]
        ,RSI.[SupplierNumber]
        ,RSI.[MasterSupplierIdentificationID]
        ,R.[RequestID]
        ,R.[RequestStateID]
        ,RS.[Name]
    FROM
        [dbo].[RequestSupplierIdentification] RSI
    INNER JOIN [dbo].[LinkRequestSupplier] LRS ON LRS.[RequestSupplierIdentificationID] = RSI.[RequestSupplierIdentificationID]
    INNER JOIN [dbo].[Request] R ON R.[RequestID] = LRS.[RequestID]
    INNER JOIN [dbo].[MDRequestState] RS ON RS.[RequestStateID] = R.[RequestStateID]
    WHERE
        RSI.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID
    ORDER BY
        RSI.[RequestSupplierIdentificationID]
END
GO

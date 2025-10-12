USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestDetailDetailsBySIAndDetails]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestDetail
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestDetailDetailsBySIAndDetails] 
	@RequestSupplierIdentificationID INT,
	@RequestSupplierDetailID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         RD.[RequestDetailID]
        ,RD.[RequestID]
        ,RD.[RequestDetailActionID]
        ,RD.[RequestStateID]
        ,RD.[CreatedUserID]
        ,RD.[CreatedDate]
        ,RD.[EditUserID]
        ,RD.[EditDate]
		,RS.[Name] [RequestState]
		,RD.[AllowRemove]
    FROM
		[dbo].[RequestSupplierIdentification] RSI WITH(NOLOCK)
		INNER JOIN [dbo].[LinkRequestSupplier] LRS  WITH(NOLOCK)
			ON LRS.[RequestSupplierIdentificationID] = RSI.[RequestSupplierIdentificationID]
		INNER JOIN [dbo].[Request] R  WITH(NOLOCK)
			ON R.[RequestID] = LRS.[RequestID]
        INNER JOIN [dbo].[RequestDetail] RD WITH(NOLOCK)
			ON RD.[RequestID] = R.[RequestID]
		INNER JOIN [dbo].[LinkRequestSupplierIdentification] LRSI WITH(NOLOCK)
			ON LRSI.[RequestDetailID] = RD.[RequestDetailID]
			AND LRSI.[RequestSupplierDetailID] = @RequestSupplierDetailID
		INNER JOIN [dbo].[MDRequestState] RS WITH(NOLOCK)
			ON RS.[RequestStateID] = RD.[RequestStateID]
    WHERE
        RSI.[RequestSupplierIdentificationID] = @RequestSupplierIdentificationID;
END

GO

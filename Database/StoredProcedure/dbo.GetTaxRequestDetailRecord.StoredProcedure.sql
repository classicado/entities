USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetTaxRequestDetailRecord]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Get the request detail record for tax
-- =============================================
CREATE PROCEDURE [dbo].[GetTaxRequestDetailRecord]
    (
     @RequestID VARCHAR(500)
    )
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         RD.RequestDetailID
        ,LRT.RequestTaxID
        ,RD.RequestStateID SubsetState
    FROM RequestDetail RD WITH (NOLOCK)
    JOIN MDRequestAction MDRA WITH (NOLOCK) ON MDRA.RequestActionID = RD.RequestDetailActionID  
											AND MDRA.Name IN ('AddTax', 'EditTax')
    JOIN LinkRequestTax LRT WITH (NOLOCK) ON LRT.RequestDetailID = RD.RequestDetailID
    WHERE
        RD.RequestID = @RequestID;
END

GO

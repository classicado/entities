USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetAddressRequestDetailRecords]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date:
-- Description:	Selects a list of all RequestAddress for a specified supplier
-- =============================================
CREATE PROCEDURE [dbo].[GetAddressRequestDetailRecords]
    (
     @RequestID VARCHAR(500)
    )
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         RD.RequestDetailID [RequestDetailID]
        ,LRA.RequestAddressID 
        ,RD.RequestStateID [DetailsState]
    FROM
        RequestDetail RD WITH (NOLOCK)
    JOIN MDRequestAction MDRA WITH (NOLOCK) ON MDRA.RequestActionID = RD.RequestDetailActionID  
											AND MDRA.Name IN ('AddAddress', 'EditAddress')
    JOIN LinkRequestAddress LRA WITH (NOLOCK) ON LRA.RequestDetailID = RD.RequestDetailID
    WHERE
        RD.RequestID = @RequestID;
END

GO

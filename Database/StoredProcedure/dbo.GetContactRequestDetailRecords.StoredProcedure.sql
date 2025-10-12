USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetContactRequestDetailRecords]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Christo Steyn
-- Create date:
-- Description:	Selects a list of all RequestContact for a specified supplier
-- =============================================
CREATE PROCEDURE [dbo].[GetContactRequestDetailRecords]
    (
     @RequestID VARCHAR(500)
    )
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         RD.RequestDetailID
        ,LRC.RequestContactID
        ,RD.RequestStateID SubsetState
    FROM
        RequestDetail RD WITH (NOLOCK)
    JOIN MDRequestAction MDRA WITH (NOLOCK) ON MDRA.RequestActionID = RD.RequestDetailActionID  
											AND MDRA.Name IN ('AddContact', 'EditContact')
    JOIN LinkRequestContact LRC WITH (NOLOCK) ON LRC.RequestDetailID = RD.RequestDetailID
    WHERE
        RD.RequestID = @RequestID;
END

GO

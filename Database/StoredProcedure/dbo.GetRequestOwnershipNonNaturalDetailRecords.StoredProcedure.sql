USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestOwnershipNonNaturalDetailRecords]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Rory
-- Description:	Selects a list of all Request associations for a specified request
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestOwnershipNonNaturalDetailRecords]
     @RequestID INT
AS
BEGIN
    SET NOCOUNT ON;

	SELECT
		 RD.[RequestDetailID]
		,LRO.RequestOwnershipNonNaturalID
		,RD.[RequestStateID] [SubsetStateID]
	FROM
		[dbo].[RequestDetail] RD WITH (NOLOCK)
	INNER JOIN [dbo].[MDRequestAction] MDRA WITH (NOLOCK) ON MDRA.[RequestActionID] = RD.[RequestDetailActionID] 
															 AND MDRA.[Name] IN ('AddEditOwnershipNonNatural')
	INNER JOIN [dbo].[LinkRequestOwnershipNonNatural] LRO WITH (NOLOCK) ON LRO.[RequestDetailID] = RD.[RequestDetailID]
	WHERE
		RD.[RequestID] = @RequestID;
END


GO

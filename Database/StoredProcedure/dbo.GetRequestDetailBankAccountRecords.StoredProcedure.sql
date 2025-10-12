USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestDetailBankAccountRecords]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-07-02
-- Description:	Selects a list of all Request Bank Accounts for a specified request
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestDetailBankAccountRecords]
     @RequestID INT
AS
BEGIN
    SET NOCOUNT ON;

	SELECT
		 RD.[RequestDetailID]
		,LRC.[RequestBankAccountID]
		,RD.[RequestStateID] [SubsetStateID]
		,RD.AllowRemove
	FROM
		[dbo].[RequestDetail] RD WITH (NOLOCK)
	INNER JOIN [dbo].[MDRequestAction] MDRA WITH (NOLOCK) ON MDRA.[RequestActionID] = RD.[RequestDetailActionID] 
															 AND MDRA.[Name] IN ('AddBankAccount', 'EditBankAccount')
	INNER JOIN [dbo].[LinkRequestBankAccount] LRC WITH (NOLOCK) ON LRC.[RequestDetailID] = RD.[RequestDetailID]
	WHERE
		RD.[RequestID] = @RequestID;
END

GO

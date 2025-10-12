USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestDetailListRequestID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects a list of all RequestDetail for the search criteria
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestDetailListRequestID] 
	@RequestID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
         [RequestDetailID]
        ,[RequestID]
        ,[RequestDetailActionID]
        ,[RequestStateID]
        ,[CreatedUserID]
        ,[CreatedDate]
        ,[EditUserID]
        ,[EditDate]
		,[AllowRemove]
    FROM
        [dbo].[RequestDetail] WITH ( NOLOCK )
    WHERE
        [RequestID] = @RequestID;
END


GO

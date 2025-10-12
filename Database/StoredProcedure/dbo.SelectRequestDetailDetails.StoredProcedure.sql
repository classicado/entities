USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SelectRequestDetailDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified RequestDetail
-- =============================================
CREATE PROCEDURE [dbo].[SelectRequestDetailDetails] 
	@RequestDetailID INT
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
        [dbo].[RequestDetail] WITH(NOLOCK)
    WHERE
        [RequestDetailID] = @RequestDetailID
        
END

GO

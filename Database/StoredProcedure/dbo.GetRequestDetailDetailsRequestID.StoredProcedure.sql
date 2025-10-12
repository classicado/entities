USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestDetailDetailsRequestID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-18
-- Description:	Selects the details for the specified RequestDetail based on the Request ID and the Request Action ID
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestDetailDetailsRequestID]
	 @RequestID INT
	,@RequestDetailActionID INT
	,@RequestDetailID INT = 0
AS
BEGIN
	SET NOCOUNT ON;

	IF (@RequestDetailID) <> 0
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
		FROM [dbo].[RequestDetail] WITH (NOLOCK)
		WHERE
			[RequestDetailID] = @RequestDetailID;
	ELSE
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
		FROM [dbo].[RequestDetail]  WITH (NOLOCK)
		WHERE
			[RequestID] = @RequestID
			AND [RequestDetailActionID] = @RequestDetailActionID;
END

GO

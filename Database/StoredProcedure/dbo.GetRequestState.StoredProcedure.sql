USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestState]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2015-05-08
-- Description:	Get Request state
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestState]
	@RequestID INT
AS
BEGIN
	SET NOCOUNT ON;

    SELECT 
		A.[RequestStateID],		
		C.RequestSupplierIdentificationID
	FROM [dbo].[MDRequestState] A WITH(NOLOCK)
	INNER JOIN [dbo].[Request] B WITH(NOLOCK) ON B.[RequestStateID] = A.[RequestStateID] AND B.[RequestID] = @RequestID
	INNER JOIN [dbo].[LinkRequestSupplier] C WITH(NOLOCK) ON B.RequestID = C.RequestID;
END

GO

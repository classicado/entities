USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRequestByMasterSupplierID]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Wickus Odendaal
-- Create date: 2016-11-21
-- Description:	Gets the request id from a master supplier id
-- =============================================
CREATE PROCEDURE [dbo].[GetRequestByMasterSupplierID]
	@MasterSupplierIdentificationID INT
AS
BEGIN
	SET NOCOUNT ON;

	SELECT 
		C.[RequestID]
	FROM [dbo].[RequestSupplierIdentification] A
	INNER JOIN [dbo].[LinkRequestSupplier] B ON B.[RequestSupplierIdentificationID] = A.[RequestSupplierIdentificationID]
	INNER JOIN [dbo].[Request] C ON C.[RequestID] = B.[RequestID]
	INNER JOIN [dbo].[MDRequestState] D ON D.[RequestStateID] = C.[RequestStateID]
									AND D.[Name] <> 'Closed'
	WHERE
		A.[MasterSupplierIdentificationID] = @MasterSupplierIdentificationID;
END
GO

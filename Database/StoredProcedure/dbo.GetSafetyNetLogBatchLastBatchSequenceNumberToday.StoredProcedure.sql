USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSafetyNetLogBatchLastBatchSequenceNumberToday]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetSafetyNetLogBatchLastBatchSequenceNumberToday] 
(
	@BatchNumber Int Output
)
AS
BEGIN
	SET NOCOUNT ON;
	SET @BatchNumber = 0
    
	SELECT 
		@BatchNumber = ISNULL(Max(B.BatchNumber), 0)
	FROM 
		SafetyNetLogBatch B
	WHERE 
		UploadDownload = 'UPLOAD' and B.IsComplete = 1
END

GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRFQEvaluationFile]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRFQEvaluationFile]
(
    @RFQAwardingFileID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

	UPDATE RFQAwardingFile SET Deleted = 1 where RFQAwardingFileID= @RFQAwardingFileID
 
END
GO

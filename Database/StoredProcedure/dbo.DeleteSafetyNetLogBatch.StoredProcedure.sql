USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteSafetyNetLogBatch]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified SafetyNetLogBatch
-- =============================================
CREATE PROCEDURE [dbo].[DeleteSafetyNetLogBatch]
(
    @LogID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM SafetyNetLogBatch
    WHERE
        LogID = @LogID
        

END

GO

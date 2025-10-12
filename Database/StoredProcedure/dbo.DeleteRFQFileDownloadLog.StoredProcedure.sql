USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteRFQFileDownloadLog]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Delete the specified RFQFileDownloadLog
-- =============================================
CREATE PROCEDURE [dbo].[DeleteRFQFileDownloadLog]
(
    @RFQFileDownloadLogID int
    
)
AS
BEGIN
	SET NOCOUNT ON;

    DELETE FROM RFQFileDownloadLog
    WHERE
        RFQFileDownloadLogID = @RFQFileDownloadLogID
        

END
GO

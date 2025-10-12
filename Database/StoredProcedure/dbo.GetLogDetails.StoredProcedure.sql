USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLogDetails]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Selects the details for the specified Log
-- =============================================
CREATE PROCEDURE [dbo].[GetLogDetails]
(
	@LogId int
)
AS
BEGIN
	SET NOCOUNT ON;

	SELECT
        LogId,
        Date,
        IPAddress,
        OperatingSystem,
        BrowserType,
        BrowserVersion,
        ScreenResulotion,
        Thread,
        Level,
        Logger,
        Message,
        Exception,
        ViewAction,
        ServiceAction,
        SupplierNumber,
        SupplierRequestNumber,
        Email,
        CellphoneNumber
        
	FROM
        Log WITH(NOLOCK)
	WHERE
		LogId = @LogId
END

GO

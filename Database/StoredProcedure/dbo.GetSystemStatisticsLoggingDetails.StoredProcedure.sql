USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetSystemStatisticsLoggingDetails]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Rory McCrindle
-- Create date:
-- Description:	Selects the details for the specified SystemStatisticsLogging
-- =============================================
CREATE PROCEDURE [dbo].[GetSystemStatisticsLoggingDetails]

AS
BEGIN
	SET NOCOUNT ON;

	SELECT TOP 1
        [DateStatisticsLogged],
        [Users],
        [UsersActive],
        [UsersLoggedIn],
        [RequestRecords],
        [RequestRecordsClosed],
        [RequestRecordsActive],
        [MasterRecords],
        [NonMasterRequests],
        [LogEntries],
        [SupportRequests]
        
	FROM 
        [SystemStatisticsLogging] WITH(NOLOCK)
	ORDER BY [DateStatisticsLogged] DESC
        
END
GO

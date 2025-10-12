USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddLatestStatistics]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ======================================================
-- Author:		Thuli Chamane
-- Create date: 2015-08-25
-- Description:	Populates the StatisticsLogging table
-- Usage:		EXEC  [dbo].[AddLatestStatistics]
-- =======================================================
CREATE PROCEDURE [dbo].[AddLatestStatistics]
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
	DECLARE @Users INT = (SELECT COUNT([UserID]) FROM dbo.[User] WITH(NOLOCK));
	DECLARE @UsersActive INT = (SELECT COUNT([UserID]) FROM dbo.[User] WITH(NOLOCK) WHERE [IsActive] = 1);
	DECLARE @UsersLoggedIn INT = (SELECT COUNT([UserID]) FROM dbo.[UserLogin] WITH(NOLOCK) WHERE [TokenExpireDateTime] > GETDATE());

	
	DECLARE @OosUsersLoggedIn INT = (SELECT COUNT(distinct a.[UserID]) 
									FROM dbo.[UserLogin]  a WITH(NOLOCK) 
									INNER JOIN [LinkUserRole] B WITH(NOLOCK) 
									ON   a.userid = b.userid
									AND  b.RoleID in (5,6,7,10,15,17)
									WHERE [TokenExpireDateTime] > GETDATE());
	
	
	DECLARE @RequestRecords INT = (SELECT COUNT([RequestID]) FROM dbo.[Request] WITH(NOLOCK));
	DECLARE @RequestRecordsClosed INT = (SELECT COUNT([RequestID]) FROM dbo.[Request] WITH(NOLOCK) WHERE [RequestStateID] = 5);
	DECLARE @RequestRecordsActive INT = (SELECT COUNT([RequestID]) FROM dbo.[Request] WITH(NOLOCK) WHERE [RequestStateID] <> 5);
	DECLARE @MasterRecords INT = (SELECT 
									COUNT([MasterSupplierIdentificationID]) 
								FROM 
									dbo.[MasterSupplierIdentification] SI WITH(NOLOCK)
									INNER JOIN MDSupplierState SS  WITH(NOLOCK)
										ON SS.SupplierStateID = SI.SupplierStateID
										AND SS.EventCode <> 'STATE_DELETED'
								);

	DECLARE @NonMasterRequests INT = (SELECT        COUNT(A.[RequestSupplierIdentificationID])
									FROM        dbo.[RequestSupplierIdentification] A
									INNER JOIN [dbo].[LinkRequestSupplier] B ON A.RequestSupplierIdentificationID = B.RequestSupplierIdentificationID
									INNER JOIN [dbo].[Request] C ON B.RequestID = C.RequestID
									INNER JOIN [dbo].[MDRequestState] D ON D.RequestStateID = C.RequestStateID 
										    AND D.RequestStateID =1 
										    AND A.MasterSupplierIdentificationID = 0);

	DECLARE @LogEntries INT = (SELECT COUNT([LogId]) FROM dbo.[Log] WITH(NOLOCK));
	DECLARE @SupportRequests INT = (SELECT COUNT([FeedbackId]) FROM dbo.[Feedback] WITH(NOLOCK));

INSERT INTO [dbo].[SystemStatisticsLogging]
		([Users]
		,[UsersActive]
		,[UsersLoggedIn]
		,[OosUsersLoggedIn]
		,[RequestRecords]
		,[RequestRecordsClosed]
		,[RequestRecordsActive]
		,[MasterRecords]
		,[NonMasterRequests]
		,[LogEntries]
		,[SupportRequests])
	VALUES
		(@Users
		,@UsersActive
		,@UsersLoggedIn
		,@OosUsersLoggedIn
		,@RequestRecords
		,@RequestRecordsClosed
		,@RequestRecordsActive
		,@MasterRecords
		,@NonMasterRequests
		,@LogEntries
		,@SupportRequests);
END
GO

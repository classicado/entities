USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[ArchiveOldLogEntries_2]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO



-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[ArchiveOldLogEntries_2]
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    SET transaction isolation level read uncommitted;

	--Create Archive table
	IF NOT EXISTS (SELECT * FROM CentralSupplierMaster_Archive.sys.objects WHERE object_id = OBJECT_ID(N'CentralSupplierMaster_Archive.[dbo].[LogArchive]') AND type in (N'U'))
	BEGIN
	CREATE TABLE CentralSupplierMaster_Archive.[dbo].[LogArchive](
		[LogArchiveID] UniqueIdentifier NOT NULL DEFAULT(NewID()),
		[LogId] [bigint] NOT NULL,
		[Date] [datetime] NOT NULL,
		[IPAddress] [varchar](20) NULL,
		[OperatingSystem] [varchar](100) NULL,
		[BrowserType] [varchar](100) NULL,
		[BrowserVersion] [varchar](100) NULL,
		[ScreenResulotion] [varchar](50) NULL,
		[Thread] [varchar](255) NOT NULL,
		[Level] [varchar](50) NOT NULL,
		[Logger] [varchar](255) NOT NULL,
		[Message] [varchar](4000) NOT NULL,
		[Exception] [varchar](2000) NULL,
		[ViewAction] [varchar](250) NULL,
		[ServiceAction] [varchar](250) NULL,
		[SupplierNumber] [varchar](11) NULL,
		[SupplierRequestNumber] [varchar](11) NULL,
		[Email] [varchar](50) NULL,
		[CellphoneNumber] [varchar](50) NULL)
	END

	--Create Archive table for remote service
	IF NOT EXISTS (SELECT * FROM CentralSupplierMaster_Archive.sys.objects WHERE object_id = OBJECT_ID(N'CentralSupplierMaster_Archive.[dbo].[RemoteServiceRequestArchive]') AND type in (N'U'))
	BEGIN
	CREATE TABLE CentralSupplierMaster_Archive.[dbo].[RemoteServiceRequestArchive](
		[RemoteServiceRequestArchiveID] UniqueIdentifier NOT NULL DEFAULT(NewID()),
		[RemoteServiceRequestID] [bigint] NOT NULL,
		[RemoteServiceID] [int] NOT NULL,
		[RequestReference] [uniqueidentifier] NOT NULL,
		[RequestMessage] [varchar](max) NULL,
		[ResponseMessage] [varchar](max) NULL,
		[RequestFailed] [bit] NULL,
		[ExceptionMessage] [varchar](max) NULL,
		[RequestDate] [datetime] NULL,
		[ServiceURL] [varchar](255) NULL,
		[RequestSupplierIdentificationID] [int] NULL,
		[MasterSupplierIdentificationID] [int] NULL)
	END

	-----------------------------------------------------------------------------------------------------------------
	--Archive Log
	INSERT INTO CentralSupplierMaster_Archive.dbo.[LogArchive](
	[LogArchiveID], [LogId], [Date], [IPAddress], [OperatingSystem], [BrowserType], [BrowserVersion], [ScreenResulotion], [Thread],
	[Level], [Logger], [Message], [Exception], [ViewAction], [ServiceAction], [SupplierNumber], [SupplierRequestNumber],
	[Email], [CellphoneNumber]
	)
	SELECT TOP 10000
		NewID(), [LogId], [Date], [IPAddress], [OperatingSystem], [BrowserType], [BrowserVersion], [ScreenResulotion], [Thread],
		[Level], [Logger], [Message], [Exception], [ViewAction], [ServiceAction], [SupplierNumber], [SupplierRequestNumber],
		[Email], [CellphoneNumber]
	FROM
		[Log] with(nolock)
	WHERE
		[Date] < DATEADD(DAY, -1, getdate())

	--Delete archived records
	DELETE FROM [Log] WHERE [Date] < DATEADD(DAY, -1, getdate())

	-----------------------------------------------------------------------------------------------------------------
	--Archive remote service request
	INSERT INTO CentralSupplierMaster_Archive.dbo.[RemoteServiceRequestArchive]([RemoteServiceRequestArchiveID], RemoteServiceRequestID,
		RemoteServiceID, RequestReference, RequestMessage, ResponseMessage, RequestFailed,
		ExceptionMessage, RequestDate, ServiceURL, RequestSupplierIdentificationID,
		MasterSupplierIdentificationID)
	SELECT TOP 100000
		NewID(),RemoteServiceRequestID, RemoteServiceID, RequestReference, RequestMessage, ResponseMessage, RequestFailed,
		ExceptionMessage, RequestDate, ServiceURL, RequestSupplierIdentificationID,
		MasterSupplierIdentificationID
	FROM
		[RemoteServiceRequest] with(nolock)
	WHERE
		RequestDate < DATEADD(DAY, -1, getdate())

	--Delete archived records
	DELETE FROM [RemoteServiceRequest] WHERE RequestDate < DATEADD(DAY, -1, getdate())
END



GO

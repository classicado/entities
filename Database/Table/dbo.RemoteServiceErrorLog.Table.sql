USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[RemoteServiceErrorLog]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RemoteServiceErrorLog](
	[RemoteServiceErrorLogId] [int] IDENTITY(1,1) NOT NULL,
	[Error] [varchar](max) NULL,
	[RemoteServiceID] [int] NULL,
	[ErrorCount] [int] NULL,
	[SupplierNumber] [varchar](max) NULL,
	[Hour] [int] NULL,
	[CreateDate] [datetime] NULL,
	[EditDate] [datetime] NULL,
	[AccreditationNumber] [varchar](500) NULL,
	[RequestMessage] [varchar](max) NULL,
	[RequestDate] [datetime] NULL,
 CONSTRAINT [PK_RemoteServiceErrorLog] PRIMARY KEY CLUSTERED 
(
	[RemoteServiceErrorLogId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [IX_RemoteServiceErrorLog_RequestDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_RemoteServiceErrorLog_RequestDate] ON [dbo].[RemoteServiceErrorLog]
(
	[RequestDate] ASC
)
INCLUDE([ErrorCount]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_RemoteServiceErrorLog_RequestDate_2]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_RemoteServiceErrorLog_RequestDate_2] ON [dbo].[RemoteServiceErrorLog]
(
	[RequestDate] ASC
)
INCLUDE([Error],[ErrorCount],[SupplierNumber],[Hour],[AccreditationNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_RemoteServiceErrorLog_RequestDate_Hour]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_RemoteServiceErrorLog_RequestDate_Hour] ON [dbo].[RemoteServiceErrorLog]
(
	[RequestDate] ASC,
	[Hour] ASC
)
INCLUDE([ErrorCount]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

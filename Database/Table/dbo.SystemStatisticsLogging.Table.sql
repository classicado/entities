USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemStatisticsLogging]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemStatisticsLogging](
	[DateStatisticsLogged] [datetime] NOT NULL,
	[Users] [int] NOT NULL,
	[UsersActive] [int] NOT NULL,
	[UsersLoggedIn] [int] NOT NULL,
	[RequestRecords] [int] NOT NULL,
	[RequestRecordsClosed] [int] NOT NULL,
	[RequestRecordsActive] [int] NOT NULL,
	[MasterRecords] [int] NOT NULL,
	[NonMasterRequests] [int] NOT NULL,
	[LogEntries] [int] NOT NULL,
	[SupportRequests] [int] NULL,
	[OosUsersLoggedIn] [int] NULL,
 CONSTRAINT [PK_StatisticsLogging] PRIMARY KEY CLUSTERED 
(
	[DateStatisticsLogged] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SystemStatisticsLogging] ADD  DEFAULT (getdate()) FOR [DateStatisticsLogged]
GO

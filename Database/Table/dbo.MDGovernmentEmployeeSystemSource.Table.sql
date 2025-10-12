USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDGovernmentEmployeeSystemSource]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDGovernmentEmployeeSystemSource](
	[MDGovernmentEmployeeSystemSourceID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[Code] [varchar](10) NOT NULL,
	[EventCode] [varchar](50) NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[IsActive] [bit] NOT NULL,
 CONSTRAINT [PK_MDGovernmentEmployeeSystemSource] PRIMARY KEY CLUSTERED 
(
	[MDGovernmentEmployeeSystemSourceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDGovernmentEmployeeSystemSource_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDGovernmentEmployeeSystemSource_TrackChanges] ON [dbo].[MDGovernmentEmployeeSystemSource]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[EventCode]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDBBBEEIRBARegisteredAuditors]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDBBBEEIRBARegisteredAuditors](
	[IRBARegisteredAuditorID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[AuditFirm] [varchar](100) NOT NULL,
	[AuditorName] [varchar](100) NOT NULL,
	[IRBANumber] [varchar](50) NOT NULL,
	[PracticeNumber] [varchar](50) NOT NULL,
	[Code] [varchar](10) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MDBBBEEIRBARegisteredAuditors] PRIMARY KEY CLUSTERED 
(
	[IRBARegisteredAuditorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDBBBEEIRBARegisteredAuditors_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDBBBEEIRBARegisteredAuditors_TrackChanges] ON [dbo].[MDBBBEEIRBARegisteredAuditors]
(
	[AuditFirm] ASC
)
INCLUDE([AuditorName],[IRBANumber],[PracticeNumber],[Code],[IsActive],[EffectiveDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

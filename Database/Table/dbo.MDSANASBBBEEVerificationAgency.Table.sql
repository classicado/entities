USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDSANASBBBEEVerificationAgency]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDSANASBBBEEVerificationAgency](
	[Name] [varchar](50) NOT NULL,
	[Code] [varchar](10) NOT NULL,
	[VerificationRegulator] [varchar](25) NOT NULL,
	[PracticeNumber] [varchar](15) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[SANASBBBEEVerificationAgencyID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[TFSTaskNumber] [int] NULL
) ON [PRIMARY]
GO
/****** Object:  Index [ClusteredIndex-20211023-113505]    Script Date: 2025-10-12 12:09:40 PM ******/
CREATE UNIQUE CLUSTERED INDEX [ClusteredIndex-20211023-113505] ON [dbo].[MDSANASBBBEEVerificationAgency]
(
	[SANASBBBEEVerificationAgencyID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDSANASBBBEEVerificationAgency_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDSANASBBBEEVerificationAgency_TrackChanges] ON [dbo].[MDSANASBBBEEVerificationAgency]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[VerificationRegulator],[PracticeNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDSANASBBBEEVerificationAgency] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDSANASBBBEEVerificationAgency] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO

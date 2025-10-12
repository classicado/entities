USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDAccreditationBody]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDAccreditationBody](
	[ParentAccreditationBodyID] [int] NULL,
	[Name] [varchar](200) NOT NULL,
	[Description] [varchar](500) NULL,
	[ServiceURL] [varchar](50) NULL,
	[IsVerificationNeeded] [bit] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[Selectable] [bit] NOT NULL,
	[AccreditationNumberLabel] [varchar](200) NULL,
	[Code] [varchar](10) NULL,
	[TFSTaskNumber] [varchar](100) NULL,
	[AccreditationBodyID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
 CONSTRAINT [PK_MDAccreditationBody] PRIMARY KEY CLUSTERED 
(
	[AccreditationBodyID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_MDAccreditationBody_AccreditationBodyID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MDAccreditationBody_AccreditationBodyID] ON [dbo].[MDAccreditationBody]
(
	[AccreditationBodyID] ASC
)
INCLUDE([Name],[Code]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IDX_MDAccreditationBody_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDAccreditationBody_TrackChanges] ON [dbo].[MDAccreditationBody]
(
	[ParentAccreditationBodyID] ASC
)
INCLUDE([Name],[Code],[Description],[ServiceURL],[IsVerificationNeeded],[IsActive],[Selectable],[AccreditationNumberLabel]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDAccreditationBody] ADD  DEFAULT ((0)) FOR [IsVerificationNeeded]
GO
ALTER TABLE [dbo].[MDAccreditationBody] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDAccreditationBody] ADD  DEFAULT ((1)) FOR [Selectable]
GO
ALTER TABLE [dbo].[MDAccreditationBody] ADD  CONSTRAINT [DF_MDAccreditationBody_AccreditationNumberLabel]  DEFAULT ('Accreditation Number') FOR [AccreditationNumberLabel]
GO
ALTER TABLE [dbo].[MDAccreditationBody]  WITH CHECK ADD  CONSTRAINT [FK_MDAccreditationBody_MDAccreditationBody] FOREIGN KEY([ParentAccreditationBodyID])
REFERENCES [dbo].[MDAccreditationBody] ([AccreditationBodyID])
GO
ALTER TABLE [dbo].[MDAccreditationBody] CHECK CONSTRAINT [FK_MDAccreditationBody_MDAccreditationBody]
GO

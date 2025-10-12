USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDIndustryClassification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDIndustryClassification](
	[IndustryClassificationID] [int] NOT NULL,
	[Code] [varchar](10) NOT NULL,
	[Name] [varchar](200) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NULL,
	[ParentIndustryClassificationID] [int] NULL,
 CONSTRAINT [PK_MDIndustryClassification] PRIMARY KEY CLUSTERED 
(
	[IndustryClassificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDIndustryClassification_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDIndustryClassification_TrackChanges] ON [dbo].[MDIndustryClassification]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[ParentIndustryClassificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDIndustryClassification] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO
ALTER TABLE [dbo].[MDIndustryClassification]  WITH CHECK ADD  CONSTRAINT [FK_MDIndustryClassification_MDIndustryClassification] FOREIGN KEY([ParentIndustryClassificationID])
REFERENCES [dbo].[MDIndustryClassification] ([IndustryClassificationID])
GO
ALTER TABLE [dbo].[MDIndustryClassification] CHECK CONSTRAINT [FK_MDIndustryClassification_MDIndustryClassification]
GO

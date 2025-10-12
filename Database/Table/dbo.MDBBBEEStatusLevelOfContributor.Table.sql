USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDBBBEEStatusLevelOfContributor]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDBBBEEStatusLevelOfContributor](
	[BBBEEStatusLevelOfContributorID] [int] NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[Code] [varchar](10) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[From1May2015Max] [int] NULL,
	[From1May2015Min] [int] NULL,
	[Prior1May2015Max] [int] NULL,
	[Prior1May2015Min] [int] NULL,
	[RecognitionPercentages] [int] NULL,
	[NewMax] [int] NULL,
	[NewMin] [int] NULL,
	[OldMax] [int] NULL,
	[OldMin] [int] NULL,
	[InterfaceValue] [varchar](200) NULL,
 CONSTRAINT [PK_MDBBBEEStatusLevelOfContributor] PRIMARY KEY CLUSTERED 
(
	[BBBEEStatusLevelOfContributorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDBBBEEStatusLevelOfContributor_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDBBBEEStatusLevelOfContributor_TrackChanges] ON [dbo].[MDBBBEEStatusLevelOfContributor]
(
	[Name] ASC
)
INCLUDE([Code],[EffectiveDate],[IsActive],[RecognitionPercentages],[NewMax],[NewMin],[OldMax],[OldMin]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDBBBEEStatusLevelOfContributor] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDBBBEEStatusLevelOfContributor] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDCommodityFamily]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDCommodityFamily](
	[CommodityFamilyID] [int] NOT NULL,
	[Name] [varchar](200) NULL,
	[IsActive] [bit] NOT NULL,
	[Code] [varchar](15) NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[SegmentID] [int] NULL,
 CONSTRAINT [PK_MDCommodityFamily] PRIMARY KEY CLUSTERED 
(
	[CommodityFamilyID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDCommodityFamily_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDCommodityFamily_TrackChanges] ON [dbo].[MDCommodityFamily]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[SegmentID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [NDX_MDCommodityFamily_Code]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NDX_MDCommodityFamily_Code] ON [dbo].[MDCommodityFamily]
(
	[Code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDCommodityFamily] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDCommodityFamily] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO
ALTER TABLE [dbo].[MDCommodityFamily]  WITH NOCHECK ADD  CONSTRAINT [FK_MDCommodityFamily_MDCommoditySegment] FOREIGN KEY([SegmentID])
REFERENCES [dbo].[MDCommoditySegment] ([CommoditySegmentID])
GO
ALTER TABLE [dbo].[MDCommodityFamily] NOCHECK CONSTRAINT [FK_MDCommodityFamily_MDCommoditySegment]
GO

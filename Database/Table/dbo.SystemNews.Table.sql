USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemNews]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemNews](
	[SystemNewsID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[SystemNewsCategoryID] [int] NOT NULL,
	[Title] [varchar](100) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[IsPinned] [bit] NOT NULL,
	[DatePosted] [datetime] NOT NULL,
	[Summary] [varchar](500) NOT NULL,
	[NewsContent] [text] NOT NULL,
	[CoverImage] [image] NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
 CONSTRAINT [PK_SystemNews] PRIMARY KEY CLUSTERED 
(
	[SystemNewsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [IX_SystemNews_DatePosted]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_SystemNews_DatePosted] ON [dbo].[SystemNews]
(
	[DatePosted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SystemNews] ADD  CONSTRAINT [DF_SystemNews_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[SystemNews] ADD  CONSTRAINT [DF_SystemNews_IsPinned]  DEFAULT ((0)) FOR [IsPinned]
GO
ALTER TABLE [dbo].[SystemNews]  WITH CHECK ADD  CONSTRAINT [FK_SystemNews_MDSystemNewsCategories] FOREIGN KEY([SystemNewsCategoryID])
REFERENCES [dbo].[MDSystemNewsCategories] ([SystemNewsCategoryID])
GO
ALTER TABLE [dbo].[SystemNews] CHECK CONSTRAINT [FK_SystemNews_MDSystemNewsCategories]
GO

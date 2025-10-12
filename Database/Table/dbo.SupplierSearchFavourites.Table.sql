USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierSearchFavourites]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierSearchFavourites](
	[SupplierSearchFavouriteID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[UserID] [int] NOT NULL,
	[GovernmentTypeID] [int] NOT NULL,
	[Name] [varchar](60) NOT NULL,
	[Description] [varchar](500) NULL,
	[TenderRefNumber] [varchar](120) NOT NULL,
	[IsPublishInternal] [bit] NOT NULL,
	[InternalStartDate] [datetime] NOT NULL,
	[InternalEndDate] [datetime] NOT NULL,
	[IsPublishExternal] [bit] NOT NULL,
	[ExternalStartDate] [datetime] NOT NULL,
	[ExternalEndDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
 CONSTRAINT [PK_SupplierSearchFavourites] PRIMARY KEY CLUSTERED 
(
	[SupplierSearchFavouriteID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_SupplierSearchFavourites_TenderRefNumber_IsPublishExternal_ExternalStartDate_ExternalEndDate]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_SupplierSearchFavourites_TenderRefNumber_IsPublishExternal_ExternalStartDate_ExternalEndDate] ON [dbo].[SupplierSearchFavourites]
(
	[TenderRefNumber] ASC,
	[IsPublishExternal] ASC,
	[ExternalStartDate] ASC,
	[ExternalEndDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

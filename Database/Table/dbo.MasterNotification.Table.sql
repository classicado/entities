USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterNotification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterNotification](
	[MasterNotificationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[NotificationTypeID] [int] NOT NULL,
	[NoticationCategoryID] [int] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
 CONSTRAINT [PK_MasterNotification] PRIMARY KEY CLUSTERED 
(
	[MasterNotificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [ix_IsActive_NotificationTypeID_Includes]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_IsActive_NotificationTypeID_Includes] ON [dbo].[MasterNotification]
(
	[IsActive] ASC,
	[NotificationTypeID] ASC
)
INCLUDE([MasterNotificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

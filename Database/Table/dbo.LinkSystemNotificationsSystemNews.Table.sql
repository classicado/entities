USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkSystemNotificationsSystemNews]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkSystemNotificationsSystemNews](
	[SystemNotificationsID] [int] NOT NULL,
	[SystemNewsID] [int] NOT NULL,
 CONSTRAINT [PK_LinkSystemNotificationsSystemNews] PRIMARY KEY CLUSTERED 
(
	[SystemNotificationsID] ASC,
	[SystemNewsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkSystemNotificationsSystemNews]  WITH CHECK ADD  CONSTRAINT [FK_LinkSystemNotificationsSystemNews_SystemNews] FOREIGN KEY([SystemNewsID])
REFERENCES [dbo].[SystemNews] ([SystemNewsID])
GO
ALTER TABLE [dbo].[LinkSystemNotificationsSystemNews] CHECK CONSTRAINT [FK_LinkSystemNotificationsSystemNews_SystemNews]
GO
ALTER TABLE [dbo].[LinkSystemNotificationsSystemNews]  WITH CHECK ADD  CONSTRAINT [FK_LinkSystemNotificationsSystemNews_SystemNotifications] FOREIGN KEY([SystemNotificationsID])
REFERENCES [dbo].[SystemNotifications] ([SystemNotificationsID])
GO
ALTER TABLE [dbo].[LinkSystemNotificationsSystemNews] CHECK CONSTRAINT [FK_LinkSystemNotificationsSystemNews_SystemNotifications]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemNotifications]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemNotifications](
	[SystemNotificationsID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[StartDate] [datetime] NOT NULL,
	[EndDate] [datetime] NOT NULL,
	[Severity] [int] NOT NULL,
	[Description] [varchar](max) NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
 CONSTRAINT [PK_SystemNotifications] PRIMARY KEY CLUSTERED 
(
	[SystemNotificationsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

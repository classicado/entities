USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemConfiguration]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemConfiguration](
	[Key] [varchar](250) NULL,
	[Value] [varchar](max) NULL,
	[ConfigBuild] [varchar](250) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

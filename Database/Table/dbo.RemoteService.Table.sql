USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[RemoteService]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RemoteService](
	[RemoteServiceID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[URL] [varchar](100) NULL
) ON [PRIMARY]
GO

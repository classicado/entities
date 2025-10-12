USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDApplications]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDApplications](
	[MDApplicationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[Name] [varchar](200) NULL,
	[Code] [varchar](50) NULL,
	[IsActive] [bit] NULL,
	[CreatedDate] [date] NOT NULL,
	[EditedDate] [date] NULL,
	[MDApplicationCode] [uniqueidentifier] NOT NULL,
	[Deleted] [bit] NULL,
 CONSTRAINT [PK_MDApplications] PRIMARY KEY CLUSTERED 
(
	[MDApplicationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

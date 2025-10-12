USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDSupplierRestrictionStatus]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDSupplierRestrictionStatus](
	[MDSupplierRestrictionStatusID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[Name] [varchar](200) NULL,
	[Description] [varchar](500) NULL,
	[EventCode] [varchar](300) NULL,
	[IsActive] [bit] NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[Deleted] [bit] NULL,
	[SortingID] [int] NULL,
 CONSTRAINT [PK_MDSupplierRestrictionStatus] PRIMARY KEY CLUSTERED 
(
	[MDSupplierRestrictionStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

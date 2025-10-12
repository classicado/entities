USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierCommodityQuestionnareComment]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierCommodityQuestionnareComment](
	[SupplierCommodityQuestionnareCommentID] [int] IDENTITY(1,1) NOT NULL,
	[CreatedUserId] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[IsActive] [bit] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[Comment] [varchar](max) NULL,
	[SupplierCommodityQuestionnareID] [int] NULL,
 CONSTRAINT [PK_SupplierCommodityQuestionnareComment] PRIMARY KEY CLUSTERED 
(
	[SupplierCommodityQuestionnareCommentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

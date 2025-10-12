USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierCommodityQuestionnareLog]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierCommodityQuestionnareLog](
	[SupplierCommodityQuestionnareLogID] [int] IDENTITY(1,1) NOT NULL,
	[SupplierCommodityQuestionnareID] [int] NOT NULL,
	[QuestionnareNumber] [varchar](50) NOT NULL,
	[CommodityID] [int] NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[AuthorisedBy] [int] NULL,
	[AuthorisedDate] [datetime] NULL,
	[QuestionnareEndDate] [datetime] NULL,
	[MDQuestionaireStatusID] [int] NULL,
	[MDGovermentID] [int] NULL,
	[MDSupplierCommodityQuestionarerRejectionReasonID] [int] NULL,
	[IsDeleted] [bit] NULL,
	[IsActive] [bit] NOT NULL,
 CONSTRAINT [PK_SupplierCommodityQuestionnareLog] PRIMARY KEY CLUSTERED 
(
	[SupplierCommodityQuestionnareLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

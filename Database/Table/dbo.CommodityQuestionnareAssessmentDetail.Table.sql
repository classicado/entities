USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[CommodityQuestionnareAssessmentDetail]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CommodityQuestionnareAssessmentDetail](
	[CommodityQuestionnareAssessmentDetailID] [int] IDENTITY(1,1) NOT NULL,
	[SupplierCommodityQuestionnareID] [int] NULL,
	[Description] [varchar](250) NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[StartRating] [int] NULL,
	[Yes_No] [bit] NULL,
	[Quantity] [int] NULL,
	[RatingComments] [varchar](500) NULL,
	[MDMDQuestionnareAssesmentMethodID] [int] NULL,
	[IsActive] [bit] NOT NULL,
	[IsDeleted] [bit] NOT NULL,
	[IsDefault] [bit] NULL,
	[ProvideEvidence] [bit] NULL,
 CONSTRAINT [PK_CommodityQuestionnareAssessmentDetail] PRIMARY KEY CLUSTERED 
(
	[CommodityQuestionnareAssessmentDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDCommodityQuestionarerRejectionReason]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDCommodityQuestionarerRejectionReason](
	[MDCommodityQuestionarerRejectionReasonID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[Code] [varchar](10) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[EventCode] [varchar](500) NULL,
 CONSTRAINT [PK_MDCommodityQuestionarerRejectionReason] PRIMARY KEY CLUSTERED 
(
	[MDCommodityQuestionarerRejectionReasonID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

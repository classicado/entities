USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[RFQSupplierCriteriaAttachmentsAnswers]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RFQSupplierCriteriaAttachmentsAnswers](
	[AnswerID] [uniqueidentifier] NOT NULL,
	[RFQID] [int] NOT NULL,
	[CriteriaID] [int] NULL,
	[AttachmentID] [int] NULL,
	[Heading] [nvarchar](max) NULL,
	[Content] [nvarchar](max) NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditedUserID] [int] NOT NULL,
	[EditedDate] [datetime] NULL,
	[SupplierNumber] [varchar](30) NULL,
PRIMARY KEY CLUSTERED 
(
	[AnswerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
ALTER TABLE [dbo].[RFQSupplierCriteriaAttachmentsAnswers] ADD  DEFAULT (newid()) FOR [AnswerID]
GO
ALTER TABLE [dbo].[RFQSupplierCriteriaAttachmentsAnswers] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO

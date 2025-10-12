USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[Feedback]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Feedback](
	[FeedbackId] [int] IDENTITY(1,1) NOT NULL,
	[CreateDate] [date] NOT NULL,
	[EmailAddress] [varchar](255) NULL,
	[Source] [varchar](255) NOT NULL,
	[Name] [varchar](250) NULL,
	[Surname] [varchar](250) NULL,
	[ContactNumber] [varchar](50) NULL,
	[Description] [varchar](max) NULL,
	[SupplierNumber] [varchar](11) NULL,
	[ProvinceID] [int] NULL,
 CONSTRAINT [PK_Feedback] PRIMARY KEY CLUSTERED 
(
	[FeedbackId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

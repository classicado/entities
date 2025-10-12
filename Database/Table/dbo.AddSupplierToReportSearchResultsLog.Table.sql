USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[AddSupplierToReportSearchResultsLog]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AddSupplierToReportSearchResultsLog](
	[AddSupplierToReportSearchResultsLogID] [int] IDENTITY(1,1) NOT NULL,
	[UserID] [int] NULL,
	[SupplierNumber] [varchar](500) NULL,
	[AddToReport] [bit] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[Deleted] [bit] NOT NULL,
 CONSTRAINT [PK_AddSupplierToReportSearchResultsLog] PRIMARY KEY CLUSTERED 
(
	[AddSupplierToReportSearchResultsLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[AddSupplierToReportSearchResultsLog] ADD  DEFAULT ((0)) FOR [Deleted]
GO

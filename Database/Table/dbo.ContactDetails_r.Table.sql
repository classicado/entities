USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[ContactDetails_r]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ContactDetails_r](
	[ContactDetailsID_r] [int] IDENTITY(1,1) NOT NULL,
	[ContactDetailsID] [int] NULL,
	[UserID] [int] NULL,
	[RequestContactID] [int] NULL,
	[Email] [varchar](50) NOT NULL,
	[Name] [varchar](250) NOT NULL,
	[Surname] [varchar](250) NULL,
	[TelephoneNumber] [varchar](50) NULL,
	[CellphoneNumber] [varchar](50) NULL,
	[FaxNumber] [varchar](50) NULL,
	[TollFreeNumber] [varchar](50) NULL,
	[WebsiteAddress] [varchar](50) NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreateDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[IDTypeID] [int] NOT NULL,
	[SAIDNumber] [varchar](50) NULL,
	[ForeignIDNumber] [varchar](50) NULL,
	[ForeignPassportNumber] [varchar](50) NULL,
	[WorkPermit] [varchar](50) NULL,
	[IsInternationalCellNo] [bit] NOT NULL,
	[WorkflowGroupIds] [varchar](50) NULL,
 CONSTRAINT [PK_ContactDetails_r] PRIMARY KEY CLUSTERED 
(
	[ContactDetailsID_r] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

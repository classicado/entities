USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDAuthorizerRejectionReason]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDAuthorizerRejectionReason](
	[MDAuthorizerRejectionReasonID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[IsActive] [bit] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[Code] [varchar](50) NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[Reason] [varchar](500) NULL,
	[EVENT_CODE] [nvarchar](50) NULL,
 CONSTRAINT [PK_MDAuthorizerRejectionReason] PRIMARY KEY CLUSTERED 
(
	[MDAuthorizerRejectionReasonID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

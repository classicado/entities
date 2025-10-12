USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemSupportPersonnel]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemSupportPersonnel](
	[SupportPersonnelID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[Username] [varchar](500) NOT NULL,
	[Workstation] [varchar](500) NOT NULL,
	[CheckInterfaces] [bit] NOT NULL,
	[GetDetails] [bit] NOT NULL,
	[GetOTP] [bit] NOT NULL,
	[GetSecurityQuestions] [bit] NOT NULL,
	[SendBulkEmail] [bit] NOT NULL,
	[SendSMS] [bit] NOT NULL,
	[UnsuspendAccount] [bit] NOT NULL,
	[UpdateCellNumber] [bit] NOT NULL,
	[UpdateEmailAddress] [bit] NOT NULL,
	[UpdateNotifications] [bit] NOT NULL,
	[VerifyAccountEmail] [bit] NOT NULL,
	[ViewFeedBack] [bit] NOT NULL,
	[PerformDataFix] [bit] NOT NULL,
	[ViewBankAudit] [bit] NOT NULL,
 CONSTRAINT [PK_SystemSupportPersonnel] PRIMARY KEY CLUSTERED 
(
	[SupportPersonnelID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SystemSupportPersonnel] ADD  CONSTRAINT [DF_SystemSupportPersonnel_PerformDataFix]  DEFAULT ((0)) FOR [PerformDataFix]
GO
ALTER TABLE [dbo].[SystemSupportPersonnel] ADD  CONSTRAINT [DF_SystemSupportPersonnel_ViewBankAudit]  DEFAULT ((0)) FOR [ViewBankAudit]
GO

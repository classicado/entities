USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SSISRestrictedSuppliers]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SSISRestrictedSuppliers](
	[Name] [varchar](1000) NULL,
	[IdentificationNumber] [varchar](1000) NULL,
	[Reason] [varchar](3000) NULL,
	[PeriodFrom] [varchar](10) NULL,
	[PeriodTo] [varchar](10) NULL,
	[AuthorisedBy] [varchar](3000) NULL,
	[ReadyForUpload] [bit] NULL,
	[IssuesIdentified] [bit] NULL,
	[TypeOfIssue] [varchar](8000) NULL
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SSISRestrictedSuppliers] ADD  DEFAULT ((0)) FOR [ReadyForUpload]
GO
ALTER TABLE [dbo].[SSISRestrictedSuppliers] ADD  DEFAULT ((0)) FOR [IssuesIdentified]
GO

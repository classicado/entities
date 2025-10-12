USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[DHACompare]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DHACompare](
	[LoginTime] [varchar](1000) NULL,
	[IsActive] [varchar](1000) NULL,
	[CreateDate] [varchar](1000) NULL,
	[Name] [varchar](1000) NULL,
	[Surname] [varchar](1000) NULL,
	[SAIDNumber] [varchar](1000) NULL,
	[ForeignIDNumber] [varchar](1000) NULL,
	[ForeignPassportNumber] [varchar](1000) NULL,
	[Role] [varchar](1000) NULL,
	[Organ of State] [varchar](1000) NULL,
	[IDTypeName] [varchar](1000) NULL,
	[DHAName] [varchar](1000) NULL,
	[DHASurname] [varchar](1000) NULL,
	[DHAErrorMessage] [varchar](1000) NULL,
	[DHACallTime] [varchar](1000) NULL,
	[DirectorSurname] [varchar](1000) NULL,
	[DirectorName] [varchar](1000) NULL,
	[DPSAName] [varchar](1000) NULL,
	[DPSASurname] [varchar](1000) NULL
) ON [PRIMARY]
GO

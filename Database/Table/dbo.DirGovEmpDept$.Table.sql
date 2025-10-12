USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[DirGovEmpDept$]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DirGovEmpDept$](
	[SupplierNumber] [nvarchar](255) NULL,
	[SAIDNumber] [float] NULL,
	[Name] [nvarchar](255) NULL,
	[Surname] [nvarchar](255) NULL,
	[Department] [nvarchar](255) NULL,
	[LegalName] [nvarchar](255) NULL
) ON [PRIMARY]
GO

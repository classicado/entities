USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterGovEmployeeDepartment]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterGovEmployeeDepartment](
	[MasterGovEmployeeDepartmentID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterSupplierFlagID] [int] NOT NULL,
	[Department] [varchar](250) NOT NULL,
 CONSTRAINT [PK_MasterGovEmployeeDepartment] PRIMARY KEY CLUSTERED 
(
	[MasterGovEmployeeDepartmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INX_MasterGovEmployeeDepartment_MasterSupplierFlagID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_MasterGovEmployeeDepartment_MasterSupplierFlagID] ON [dbo].[MasterGovEmployeeDepartment]
(
	[MasterSupplierFlagID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

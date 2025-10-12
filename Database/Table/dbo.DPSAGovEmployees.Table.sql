USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[DPSAGovEmployees]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DPSAGovEmployees](
	[DPSAGovEmployeesID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[IdentificationNumber] [varchar](20) NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[Lastname] [varchar](120) NOT NULL,
	[isValid] [bit] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[GovernmentTypeID] [int] NOT NULL,
	[Department] [varchar](120) NOT NULL,
	[LastVerificationDate] [datetime] NULL,
 CONSTRAINT [PK_DPSAGovEmployees] PRIMARY KEY CLUSTERED 
(
	[DPSAGovEmployeesID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [DPSAGovEmployees_IX]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [DPSAGovEmployees_IX] ON [dbo].[DPSAGovEmployees]
(
	[IdentificationNumber] ASC
)
INCLUDE([Department]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[DPSAGovEmployees] ADD  CONSTRAINT [DF_DPSAGovEmployees]  DEFAULT (getdate()) FOR [LastVerificationDate]
GO
ALTER TABLE [dbo].[DPSAGovEmployees]  WITH CHECK ADD  CONSTRAINT [FK_DPSAGovEmployees_GovernmentType] FOREIGN KEY([GovernmentTypeID])
REFERENCES [dbo].[MDGovernmentType] ([GovernmentTypeID])
GO
ALTER TABLE [dbo].[DPSAGovEmployees] CHECK CONSTRAINT [FK_DPSAGovEmployees_GovernmentType]
GO

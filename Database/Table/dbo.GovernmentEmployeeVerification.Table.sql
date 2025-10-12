USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[GovernmentEmployeeVerification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GovernmentEmployeeVerification](
	[GovernmentEmployeeVerificationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[IdentificationNumber] [varchar](20) NOT NULL,
	[DepartmentName] [varchar](200) NOT NULL,
	[MDGovernmentEmployeeSystemSourceID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditDate] [datetime] NOT NULL,
 CONSTRAINT [PK_GovernmentEmployeeVerification] PRIMARY KEY CLUSTERED 
(
	[GovernmentEmployeeVerificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INDEX_GovernmentEmployeeVerification]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_GovernmentEmployeeVerification] ON [dbo].[GovernmentEmployeeVerification]
(
	[EditDate] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [INX_GovernmentEmployeeVerification_IdentificationNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_GovernmentEmployeeVerification_IdentificationNumber] ON [dbo].[GovernmentEmployeeVerification]
(
	[IdentificationNumber] ASC
)
INCLUDE([GovernmentEmployeeVerificationID],[DepartmentName],[MDGovernmentEmployeeSystemSourceID],[CreatedDate],[EditDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_GovernmentEmployeeVerification_MDGovernmentEmployeeSystemSourceID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_GovernmentEmployeeVerification_MDGovernmentEmployeeSystemSourceID] ON [dbo].[GovernmentEmployeeVerification]
(
	[MDGovernmentEmployeeSystemSourceID] ASC
)
INCLUDE([IdentificationNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[GovernmentEmployeeVerification] ADD  CONSTRAINT [DF_GovernmentEmployeeVerification_CreatedDate]  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[GovernmentEmployeeVerification] ADD  CONSTRAINT [DF_GovernmentEmployeeVerification_EditDate]  DEFAULT (getdate()) FOR [EditDate]
GO
ALTER TABLE [dbo].[GovernmentEmployeeVerification]  WITH CHECK ADD  CONSTRAINT [FK_GovernmentEmployeeVerification_MDGovernmentEmployeeSystemSource] FOREIGN KEY([MDGovernmentEmployeeSystemSourceID])
REFERENCES [dbo].[MDGovernmentEmployeeSystemSource] ([MDGovernmentEmployeeSystemSourceID])
GO
ALTER TABLE [dbo].[GovernmentEmployeeVerification] CHECK CONSTRAINT [FK_GovernmentEmployeeVerification_MDGovernmentEmployeeSystemSource]
GO

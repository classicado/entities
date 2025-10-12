USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterOwnership]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterOwnership](
	[MasterOwnershipID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[IsRegistered] [bit] NULL,
	[CountryID] [int] NULL,
	[IDTypeID] [int] NULL,
	[DirectorStatusID] [int] NULL,
	[IDNumber] [varchar](50) NULL,
	[SAIDNumber] [varchar](50) NULL,
	[ForeignIDNUmber] [varchar](50) NULL,
	[ForeignPassportNumber] [varchar](50) NULL,
	[WorkPermitNumber] [varchar](50) NULL,
	[Name] [varchar](500) NULL,
	[Surname] [varchar](500) NULL,
	[AppointmentDate] [datetime] NULL,
	[IsActive] [bit] NOT NULL,
	[CeatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[DirectorTypeID] [int] NULL,
	[LastValidationDate] [datetime] NOT NULL,
	[CellphoneNumber] [varchar](50) NULL,
	[Email] [varchar](50) NULL,
	[EthnicGroupID] [int] NULL,
	[GenderID] [int] NULL,
	[IsOwner] [bit] NOT NULL,
	[IsSIImport] [bit] NOT NULL,
	[OwnershipPercentage] [numeric](18, 2) NULL,
	[SuburbID] [int] NULL,
	[SACompanyRegistrationNumber] [varchar](50) NULL,
	[CIPCOriginalNumber] [varchar](50) NULL,
	[SATrustNumber] [varchar](50) NULL,
	[NonProfitOrganisationNumber] [varchar](50) NULL,
	[OwnershipSource] [varchar](255) NULL,
	[OwnershipLastValidationDate] [datetime] NULL,
	[ForceNumber] [varchar](50) NULL,
	[IDMilitaryNumber] [varchar](50) NULL,
	[DoctorsName] [varchar](500) NULL,
	[DoctorsSurname] [varchar](500) NULL,
	[PracticeNumber] [varchar](50) NULL,
	[DateIssued] [datetime] NULL,
	[DRDateIssued] [datetime] NULL,
 CONSTRAINT [PK_MasterOwnership] PRIMARY KEY CLUSTERED 
(
	[MasterOwnershipID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [INX_MasterOwnership_ForeignIDNUmber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_MasterOwnership_ForeignIDNUmber] ON [dbo].[MasterOwnership]
(
	[ForeignIDNUmber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [INX_MasterOwnership_ForeignPassportNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_MasterOwnership_ForeignPassportNumber] ON [dbo].[MasterOwnership]
(
	[ForeignPassportNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [INX_MasterOwnership_IDTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_MasterOwnership_IDTypeID] ON [dbo].[MasterOwnership]
(
	[IDTypeID] ASC
)
INCLUDE([MasterOwnershipID],[GenderID],[OwnershipPercentage],[SuburbID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [INX_MasterOwnership_SAIDNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_MasterOwnership_SAIDNumber] ON [dbo].[MasterOwnership]
(
	[SAIDNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_DirectorStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_DirectorStatusID] ON [dbo].[MasterOwnership]
(
	[DirectorStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_DirectorTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_DirectorTypeID] ON [dbo].[MasterOwnership]
(
	[DirectorTypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterOwnership_DirectorStatusID_IsSIImport]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnership_DirectorStatusID_IsSIImport] ON [dbo].[MasterOwnership]
(
	[DirectorStatusID] ASC,
	[IsSIImport] ASC
)
INCLUDE([LastValidationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterOwnership_IDTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnership_IDTypeID] ON [dbo].[MasterOwnership]
(
	[IDTypeID] ASC
)
INCLUDE([DirectorStatusID],[SAIDNumber],[Name],[Surname],[IsActive],[EditDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterOwnership_IDTypeID_DirectorStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnership_IDTypeID_DirectorStatusID] ON [dbo].[MasterOwnership]
(
	[IDTypeID] ASC,
	[DirectorStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterOwnership_IDTypeID_incl]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnership_IDTypeID_incl] ON [dbo].[MasterOwnership]
(
	[IDTypeID] ASC
)
INCLUDE([DirectorStatusID],[SAIDNumber],[ForeignIDNUmber],[ForeignPassportNumber],[Name],[Surname]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterOwnership_IsActive_2]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnership_IsActive_2] ON [dbo].[MasterOwnership]
(
	[IsActive] ASC
)
INCLUDE([IDTypeID],[DirectorStatusID],[SAIDNumber],[ForeignIDNUmber],[ForeignPassportNumber]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterOwnership_IsOwner]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnership_IsOwner] ON [dbo].[MasterOwnership]
(
	[IsOwner] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterOwnership_IsSIImport]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnership_IsSIImport] ON [dbo].[MasterOwnership]
(
	[IsSIImport] ASC
)
INCLUDE([DirectorStatusID],[LastValidationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterOwnership_IsSIImport_2]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnership_IsSIImport_2] ON [dbo].[MasterOwnership]
(
	[IsSIImport] ASC
)
INCLUDE([SAIDNumber],[ForeignIDNUmber],[ForeignPassportNumber],[CreatedDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterOwnership] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MasterOwnership] ADD  DEFAULT ('1900/01/01') FOR [LastValidationDate]
GO
ALTER TABLE [dbo].[MasterOwnership] ADD  DEFAULT ((0)) FOR [IsOwner]
GO
ALTER TABLE [dbo].[MasterOwnership] ADD  DEFAULT ((0)) FOR [IsSIImport]
GO
ALTER TABLE [dbo].[MasterOwnership]  WITH CHECK ADD  CONSTRAINT [FK_MasterOwnership_MDCountry] FOREIGN KEY([CountryID])
REFERENCES [dbo].[MDCountry] ([CountryID])
GO
ALTER TABLE [dbo].[MasterOwnership] CHECK CONSTRAINT [FK_MasterOwnership_MDCountry]
GO
ALTER TABLE [dbo].[MasterOwnership]  WITH CHECK ADD  CONSTRAINT [FK_MasterOwnership_MDDirectorStatus] FOREIGN KEY([DirectorStatusID])
REFERENCES [dbo].[MDDirectorStatus] ([DirectorStatusID])
GO
ALTER TABLE [dbo].[MasterOwnership] CHECK CONSTRAINT [FK_MasterOwnership_MDDirectorStatus]
GO
ALTER TABLE [dbo].[MasterOwnership]  WITH CHECK ADD  CONSTRAINT [FK_MasterOwnership_MDDirectorType] FOREIGN KEY([DirectorTypeID])
REFERENCES [dbo].[MDDirectorType] ([DirectorTypeID])
GO
ALTER TABLE [dbo].[MasterOwnership] CHECK CONSTRAINT [FK_MasterOwnership_MDDirectorType]
GO
ALTER TABLE [dbo].[MasterOwnership]  WITH CHECK ADD  CONSTRAINT [FK_MasterOwnership_MDIDType] FOREIGN KEY([IDTypeID])
REFERENCES [dbo].[MDIDType] ([IDTypeID])
GO
ALTER TABLE [dbo].[MasterOwnership] CHECK CONSTRAINT [FK_MasterOwnership_MDIDType]
GO

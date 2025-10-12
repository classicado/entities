USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterAccreditation]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterAccreditation](
	[MasterAccreditationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[AccreditationBodyID] [int] NOT NULL,
	[AccreditationNumber] [varchar](100) NOT NULL,
	[RegistrationDate] [datetime] NULL,
	[ExpiryDate] [datetime] NULL,
	[Description] [varchar](500) NULL,
	[IsVerified] [bit] NOT NULL,
	[StatusID] [int] NULL,
	[IsActive] [bit] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUser] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[LastVerificationDate] [datetime] NULL,
 CONSTRAINT [PK_MasterAccreditation] PRIMARY KEY CLUSTERED 
(
	[MasterAccreditationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterAccreditation_AccreditationBodyID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAccreditation_AccreditationBodyID] ON [dbo].[MasterAccreditation]
(
	[AccreditationBodyID] ASC
)
INCLUDE([IsVerified],[LastVerificationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterAccreditation_AccreditationBodyID_IsVerified]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAccreditation_AccreditationBodyID_IsVerified] ON [dbo].[MasterAccreditation]
(
	[AccreditationBodyID] ASC,
	[IsVerified] ASC
)
INCLUDE([LastVerificationDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterAccreditation_AccreditationBodyID_IsVerified_2]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAccreditation_AccreditationBodyID_IsVerified_2] ON [dbo].[MasterAccreditation]
(
	[AccreditationBodyID] ASC,
	[IsVerified] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterAccreditation_AccreditationNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAccreditation_AccreditationNumber] ON [dbo].[MasterAccreditation]
(
	[AccreditationNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterAccreditation] ADD  DEFAULT ((0)) FOR [IsVerified]
GO
ALTER TABLE [dbo].[MasterAccreditation] ADD  DEFAULT ((1)) FOR [IsActive]
GO

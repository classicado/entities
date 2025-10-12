USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterOwnershipDirectorType]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterOwnershipDirectorType](
	[MasterOwnershipDirectorTypeID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[DirectorTypeID] [int] NOT NULL,
	[MasterOwnershipID] [int] NOT NULL,
 CONSTRAINT [PK_MasterOwnershipDirectorType] PRIMARY KEY CLUSTERED 
(
	[MasterOwnershipDirectorTypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterOwnershipDirectorType_MasterOwnershipID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterOwnershipDirectorType_MasterOwnershipID] ON [dbo].[MasterOwnershipDirectorType]
(
	[MasterOwnershipID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [ix_MasterOwnershipID_Includes]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_MasterOwnershipID_Includes] ON [dbo].[MasterOwnershipDirectorType]
(
	[MasterOwnershipID] ASC
)
INCLUDE([DirectorTypeID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [ix_MasterOwnershipID_Includes_DirectorTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_MasterOwnershipID_Includes_DirectorTypeID] ON [dbo].[MasterOwnershipDirectorType]
(
	[MasterOwnershipID] ASC
)
INCLUDE([DirectorTypeID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterOwnershipDirectorType]  WITH CHECK ADD  CONSTRAINT [FK_MasterOwnershipDirectorType_MasterOwnership] FOREIGN KEY([MasterOwnershipID])
REFERENCES [dbo].[MasterOwnership] ([MasterOwnershipID])
GO
ALTER TABLE [dbo].[MasterOwnershipDirectorType] CHECK CONSTRAINT [FK_MasterOwnershipDirectorType_MasterOwnership]
GO
ALTER TABLE [dbo].[MasterOwnershipDirectorType]  WITH CHECK ADD  CONSTRAINT [FK_MasterOwnershipDirectorType_MDDirectorType] FOREIGN KEY([DirectorTypeID])
REFERENCES [dbo].[MDDirectorType] ([DirectorTypeID])
GO
ALTER TABLE [dbo].[MasterOwnershipDirectorType] CHECK CONSTRAINT [FK_MasterOwnershipDirectorType_MDDirectorType]
GO

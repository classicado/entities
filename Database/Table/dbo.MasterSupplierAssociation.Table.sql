USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterSupplierAssociation]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterSupplierAssociation](
	[MasterAssociationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterSupplierIdentificationIDRequestor] [int] NOT NULL,
	[MasterSupplierIdentificationIDRequested] [int] NOT NULL,
	[AssociationTypeID] [int] NOT NULL,
	[AssociationStatusID] [int] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MasterSupplierAssociation] PRIMARY KEY CLUSTERED 
(
	[MasterAssociationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_MasterSupplierAssociation_MasterSupplierIdentificationIDRequested_AssociationStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_MasterSupplierAssociation_MasterSupplierIdentificationIDRequested_AssociationStatusID] ON [dbo].[MasterSupplierAssociation]
(
	[MasterSupplierIdentificationIDRequested] ASC,
	[AssociationStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_MasterSupplierAssociation_MasterSupplierIdentificationIDRequestor_AssociationStatusID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_MasterSupplierAssociation_MasterSupplierIdentificationIDRequestor_AssociationStatusID] ON [dbo].[MasterSupplierAssociation]
(
	[MasterSupplierIdentificationIDRequestor] ASC,
	[AssociationStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterSupplierAssociation]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierAssociation_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierIdentificationIDRequestor])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[MasterSupplierAssociation] CHECK CONSTRAINT [FK_MasterSupplierAssociation_MasterSupplierIdentification]
GO
ALTER TABLE [dbo].[MasterSupplierAssociation]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierAssociation_MasterSupplierIdentification1] FOREIGN KEY([MasterSupplierIdentificationIDRequested])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[MasterSupplierAssociation] CHECK CONSTRAINT [FK_MasterSupplierAssociation_MasterSupplierIdentification1]
GO
ALTER TABLE [dbo].[MasterSupplierAssociation]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierAssociation_MDAssociation] FOREIGN KEY([AssociationTypeID])
REFERENCES [dbo].[MDAssociation] ([AssociationID])
GO
ALTER TABLE [dbo].[MasterSupplierAssociation] CHECK CONSTRAINT [FK_MasterSupplierAssociation_MDAssociation]
GO
ALTER TABLE [dbo].[MasterSupplierAssociation]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierAssociation_MDAssociationStatus] FOREIGN KEY([AssociationStatusID])
REFERENCES [dbo].[MDAssociationStatus] ([AssociationStatusID])
GO
ALTER TABLE [dbo].[MasterSupplierAssociation] CHECK CONSTRAINT [FK_MasterSupplierAssociation_MDAssociationStatus]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkIndicator]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkIndicator](
	[LinkIndicatorID] [int] NOT NULL,
	[SupplierClassificationID] [int] NOT NULL,
	[SupplierSubClassificationID] [int] NOT NULL,
	[GovernmentTypeID] [int] NOT NULL,
	[IsActive] [bit] NOT NULL,
 CONSTRAINT [PK_LinkIndicator] PRIMARY KEY CLUSTERED 
(
	[LinkIndicatorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [CentralSupplierMaster_Prod_LinkIndicator]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [CentralSupplierMaster_Prod_LinkIndicator] ON [dbo].[LinkIndicator]
(
	[SupplierClassificationID] ASC,
	[SupplierSubClassificationID] ASC,
	[GovernmentTypeID] ASC,
	[IsActive] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [CentralSupplierMaster_Prod_LinkIndicator_2]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [CentralSupplierMaster_Prod_LinkIndicator_2] ON [dbo].[LinkIndicator]
(
	[SupplierClassificationID] ASC
)
INCLUDE([LinkIndicatorID],[SupplierSubClassificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [CentralSupplierMaster_Prod_LinkIndicator_3]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [CentralSupplierMaster_Prod_LinkIndicator_3] ON [dbo].[LinkIndicator]
(
	[SupplierSubClassificationID] ASC
)
INCLUDE([SupplierClassificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [Ix_LinkIndicator_GovermentTypeID_SupplierclassID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [Ix_LinkIndicator_GovermentTypeID_SupplierclassID] ON [dbo].[LinkIndicator]
(
	[GovernmentTypeID] ASC,
	[SupplierClassificationID] ASC
)
INCLUDE([SupplierSubClassificationID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_LinkIndicator_SupplierSubClassificationID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_LinkIndicator_SupplierSubClassificationID] ON [dbo].[LinkIndicator]
(
	[SupplierSubClassificationID] ASC
)
INCLUDE([GovernmentTypeID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [NCI_CentralSupplierMaster_Prod_LinkIndicator]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCI_CentralSupplierMaster_Prod_LinkIndicator] ON [dbo].[LinkIndicator]
(
	[SupplierClassificationID] ASC,
	[SupplierSubClassificationID] ASC,
	[GovernmentTypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkIndicator] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[LinkIndicator]  WITH CHECK ADD  CONSTRAINT [FK_LinkIndicator_MDGovernmentType] FOREIGN KEY([GovernmentTypeID])
REFERENCES [dbo].[MDGovernmentType] ([GovernmentTypeID])
GO
ALTER TABLE [dbo].[LinkIndicator] CHECK CONSTRAINT [FK_LinkIndicator_MDGovernmentType]
GO
ALTER TABLE [dbo].[LinkIndicator]  WITH CHECK ADD  CONSTRAINT [FK_LinkIndicator_MDSupplierClassification] FOREIGN KEY([SupplierClassificationID])
REFERENCES [dbo].[MDSupplierClassification] ([SupplierClassificationID])
GO
ALTER TABLE [dbo].[LinkIndicator] CHECK CONSTRAINT [FK_LinkIndicator_MDSupplierClassification]
GO
ALTER TABLE [dbo].[LinkIndicator]  WITH CHECK ADD  CONSTRAINT [FK_LinkIndicator_MDSupplierSubClassification] FOREIGN KEY([SupplierSubClassificationID])
REFERENCES [dbo].[MDSupplierSubClassification] ([SupplierSubClassificationID])
GO
ALTER TABLE [dbo].[LinkIndicator] CHECK CONSTRAINT [FK_LinkIndicator_MDSupplierSubClassification]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterIndustryClassification]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterIndustryClassification](
	[MasterIndustryClassificationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[MDIndustryClassificationID] [int] NOT NULL,
	[PercentageRanking] [decimal](18, 2) NULL,
	[CoreIndustryIndicator] [bit] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MasterIndustryClassification] PRIMARY KEY CLUSTERED 
(
	[MasterIndustryClassificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INDEX_MasterIndustryClassification]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_MasterIndustryClassification] ON [dbo].[MasterIndustryClassification]
(
	[MasterSupplierIdentificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [NCI_MasterIndustryClassification_CreatedUserID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCI_MasterIndustryClassification_CreatedUserID] ON [dbo].[MasterIndustryClassification]
(
	[CreatedUserID] ASC
)
INCLUDE([CoreIndustryIndicator]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [NCI_MasterIndustryClassification_EditUserID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCI_MasterIndustryClassification_EditUserID] ON [dbo].[MasterIndustryClassification]
(
	[EditUserID] ASC
)
INCLUDE([CoreIndustryIndicator]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterIndustryClassification] ADD  CONSTRAINT [DF_MasterIndustryClassification_CoreIndustryIndicator]  DEFAULT ((0)) FOR [CoreIndustryIndicator]
GO
ALTER TABLE [dbo].[MasterIndustryClassification]  WITH CHECK ADD  CONSTRAINT [FK_MasterIndustryClassification_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierIdentificationID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[MasterIndustryClassification] CHECK CONSTRAINT [FK_MasterIndustryClassification_MasterSupplierIdentification]
GO
ALTER TABLE [dbo].[MasterIndustryClassification]  WITH CHECK ADD  CONSTRAINT [FK_MasterIndustryClassification_MDIndustryClassification] FOREIGN KEY([MDIndustryClassificationID])
REFERENCES [dbo].[MDIndustryClassification] ([IndustryClassificationID])
GO
ALTER TABLE [dbo].[MasterIndustryClassification] CHECK CONSTRAINT [FK_MasterIndustryClassification_MDIndustryClassification]
GO

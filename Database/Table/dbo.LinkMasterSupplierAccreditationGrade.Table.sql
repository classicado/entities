USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierAccreditationGrade]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierAccreditationGrade](
	[LinkMasterSupplierAccreditationGradeID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterSupplierAccreditationID] [int] NOT NULL,
	[AccreditationGradeID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierAccreditationGrade] PRIMARY KEY CLUSTERED 
(
	[LinkMasterSupplierAccreditationGradeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [NCI_LinkMasterSupplierAccreditationGrade_MasterSupplierAccreditationID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCI_LinkMasterSupplierAccreditationGrade_MasterSupplierAccreditationID] ON [dbo].[LinkMasterSupplierAccreditationGrade]
(
	[MasterSupplierAccreditationID] ASC
)
INCLUDE([LinkMasterSupplierAccreditationGradeID],[AccreditationGradeID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierAccreditationGrade]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierAccreditationGrade_AccreditationGrade] FOREIGN KEY([AccreditationGradeID])
REFERENCES [dbo].[MDAccreditationGrade] ([AccreditationGradeID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierAccreditationGrade] CHECK CONSTRAINT [FK_LinkMasterSupplierAccreditationGrade_AccreditationGrade]
GO
ALTER TABLE [dbo].[LinkMasterSupplierAccreditationGrade]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierAccreditationGrade_MasterAccreditation] FOREIGN KEY([MasterSupplierAccreditationID])
REFERENCES [dbo].[MasterAccreditation] ([MasterAccreditationID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierAccreditationGrade] CHECK CONSTRAINT [FK_LinkMasterSupplierAccreditationGrade_MasterAccreditation]
GO

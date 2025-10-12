USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierAccreditationClass]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierAccreditationClass](
	[LinkMasterSupplierAccreditationClassID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[LinkMasterSupplierAccreditationGradeID] [int] NOT NULL,
	[AccreditationClassID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierAccreditationClass] PRIMARY KEY CLUSTERED 
(
	[LinkMasterSupplierAccreditationClassID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [NCI_LinkMasterSupplierAccreditationClass]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCI_LinkMasterSupplierAccreditationClass] ON [dbo].[LinkMasterSupplierAccreditationClass]
(
	[LinkMasterSupplierAccreditationGradeID] ASC
)
INCLUDE([AccreditationClassID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkMasterSupplierAccreditationClass]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierAccreditationClass_AccreditationClass] FOREIGN KEY([AccreditationClassID])
REFERENCES [dbo].[MDAccreditationClass] ([AccreditationClassID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierAccreditationClass] CHECK CONSTRAINT [FK_LinkMasterSupplierAccreditationClass_AccreditationClass]
GO
ALTER TABLE [dbo].[LinkMasterSupplierAccreditationClass]  WITH CHECK ADD  CONSTRAINT [FK_LinkMasterSupplierAccreditationClass_LinkMasterSupplierAccreditationGrade] FOREIGN KEY([LinkMasterSupplierAccreditationGradeID])
REFERENCES [dbo].[LinkMasterSupplierAccreditationGrade] ([LinkMasterSupplierAccreditationGradeID])
GO
ALTER TABLE [dbo].[LinkMasterSupplierAccreditationClass] CHECK CONSTRAINT [FK_LinkMasterSupplierAccreditationClass_LinkMasterSupplierAccreditationGrade]
GO

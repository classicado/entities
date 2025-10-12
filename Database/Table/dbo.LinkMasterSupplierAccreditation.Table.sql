USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierAccreditation]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierAccreditation](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[MasterAccreditationID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierAccreditation] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC,
	[MasterAccreditationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [ix_LinkMasterSupplierAccreditation_20230811_4377]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_LinkMasterSupplierAccreditation_20230811_4377] ON [dbo].[LinkMasterSupplierAccreditation]
(
	[MasterAccreditationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterOwnershipDemographics]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterOwnershipDemographics](
	[MasterOwnershipID] [int] NOT NULL,
	[DemographicsID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterOwnershipDemographics] PRIMARY KEY CLUSTERED 
(
	[MasterOwnershipID] ASC,
	[DemographicsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IND_LinkMasterOwnershipDemographics_DemographicsID_MasterOwnershipID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IND_LinkMasterOwnershipDemographics_DemographicsID_MasterOwnershipID] ON [dbo].[LinkMasterOwnershipDemographics]
(
	[DemographicsID] ASC
)
INCLUDE([MasterOwnershipID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

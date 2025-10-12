USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDBBBEESpecialisedEnterprises]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDBBBEESpecialisedEnterprises](
	[SpecialisedEnterprisesID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[SupplierSubClassificationID] [int] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MDBBBEESpecialisedEnterprises] PRIMARY KEY CLUSTERED 
(
	[SpecialisedEnterprisesID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IDX_MDBBBEESpecialisedEnterprises_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDBBBEESpecialisedEnterprises_TrackChanges] ON [dbo].[MDBBBEESpecialisedEnterprises]
(
	[SupplierSubClassificationID] ASC
)
INCLUDE([EffectiveDate],[IsActive]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

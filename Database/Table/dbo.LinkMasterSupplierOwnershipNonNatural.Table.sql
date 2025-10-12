USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkMasterSupplierOwnershipNonNatural]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkMasterSupplierOwnershipNonNatural](
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[MasterOwnershipNonNaturalID] [int] NOT NULL,
 CONSTRAINT [PK_LinkMasterSupplierOwnershipNonNatural] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierIdentificationID] ASC,
	[MasterOwnershipNonNaturalID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

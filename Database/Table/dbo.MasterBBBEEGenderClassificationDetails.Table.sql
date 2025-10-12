USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBBBEEGenderClassificationDetails]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBBBEEGenderClassificationDetails](
	[MasterBBBEEGenderClassificationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterBBBEEDetailsID] [int] NOT NULL,
	[GenderID] [int] NOT NULL,
	[EthnicGroupID] [int] NOT NULL,
	[Value] [int] NOT NULL,
	[Percentage] [numeric](18, 2) NULL,
 CONSTRAINT [PK_MasterBBBEEGenderClassificationDetails] PRIMARY KEY CLUSTERED 
(
	[MasterBBBEEGenderClassificationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INDEX_MasterBBBEEGenderClassificationDetails]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_MasterBBBEEGenderClassificationDetails] ON [dbo].[MasterBBBEEGenderClassificationDetails]
(
	[MasterBBBEEDetailsID] ASC,
	[MasterBBBEEGenderClassificationID] ASC,
	[EthnicGroupID] ASC,
	[GenderID] ASC
)
INCLUDE([Value],[Percentage]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBBBEEGenderClassificationDetails] ADD  CONSTRAINT [DF_MasterBBBEEGenderClassificationDetails_Value]  DEFAULT ((0)) FOR [Value]
GO

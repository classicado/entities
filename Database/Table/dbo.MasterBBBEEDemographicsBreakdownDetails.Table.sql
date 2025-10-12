USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBBBEEDemographicsBreakdownDetails]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBBBEEDemographicsBreakdownDetails](
	[MasterBBBEEDemographicsBreakdownID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterBBBEEGenderClassificationID] [int] NOT NULL,
	[DemographicsID] [int] NOT NULL,
	[Value] [int] NOT NULL,
	[Percentage] [numeric](18, 2) NULL,
 CONSTRAINT [PK_MasterBBBEEDemographicsBreakdownDetails] PRIMARY KEY CLUSTERED 
(
	[MasterBBBEEDemographicsBreakdownID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [MIS_IX_MasterBBBEEDemographicsBreakdownDetails_MasterBBBEEGenderClassificationID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [MIS_IX_MasterBBBEEDemographicsBreakdownDetails_MasterBBBEEGenderClassificationID] ON [dbo].[MasterBBBEEDemographicsBreakdownDetails]
(
	[MasterBBBEEGenderClassificationID] ASC
)
INCLUDE([DemographicsID],[Value],[Percentage]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBBBEEDemographicsBreakdownDetails] ADD  CONSTRAINT [DF_MasterBBBEEDemographicsBreakdownDetails_Value]  DEFAULT ((0)) FOR [Value]
GO

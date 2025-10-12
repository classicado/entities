USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBBBEEEquityRaceDemographic]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBBBEEEquityRaceDemographic](
	[MasterBBBEEEquityRaceDemographicID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterBBBEEDetailsID] [int] NOT NULL,
	[RaceID] [int] NOT NULL,
	[DemographicBreakdownID] [int] NOT NULL,
	[IsOwners] [bit] NOT NULL,
	[IsEmployees] [bit] NOT NULL,
	[Value] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
 CONSTRAINT [PK_MasterBBBEEEquityRaceDemographic] PRIMARY KEY CLUSTERED 
(
	[MasterBBBEEEquityRaceDemographicID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBBBEEEquityRaceDemographic]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEEquityRaceDemographic_MasterBBBEEDetails] FOREIGN KEY([MasterBBBEEDetailsID])
REFERENCES [dbo].[MasterBBBEEDetails] ([MasterBBBEEDetailsID])
GO
ALTER TABLE [dbo].[MasterBBBEEEquityRaceDemographic] CHECK CONSTRAINT [FK_MasterBBBEEEquityRaceDemographic_MasterBBBEEDetails]
GO
ALTER TABLE [dbo].[MasterBBBEEEquityRaceDemographic]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEEquityRaceDemographic_MDBBBEEDemographicBreakdown] FOREIGN KEY([DemographicBreakdownID])
REFERENCES [dbo].[MDBBBEEDemographicBreakdown] ([DemographicBreakdownID])
GO
ALTER TABLE [dbo].[MasterBBBEEEquityRaceDemographic] CHECK CONSTRAINT [FK_MasterBBBEEEquityRaceDemographic_MDBBBEEDemographicBreakdown]
GO
ALTER TABLE [dbo].[MasterBBBEEEquityRaceDemographic]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEEquityRaceDemographic_MDBBBEERace] FOREIGN KEY([RaceID])
REFERENCES [dbo].[MDBBBEERace] ([RaceID])
GO
ALTER TABLE [dbo].[MasterBBBEEEquityRaceDemographic] CHECK CONSTRAINT [FK_MasterBBBEEEquityRaceDemographic_MDBBBEERace]
GO

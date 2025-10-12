USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBBBEEElements]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBBBEEElements](
	[MasterBBBEEElementsID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterBBBEEDetailsID] [int] NOT NULL,
	[SectorElementsID] [int] NOT NULL,
	[Score] [int] NOT NULL,
	[BonusScore] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
 CONSTRAINT [PK_MasterBBBEEElements] PRIMARY KEY CLUSTERED 
(
	[MasterBBBEEElementsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBBBEEElements]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEElements_MasterBBBEEDetails] FOREIGN KEY([MasterBBBEEDetailsID])
REFERENCES [dbo].[MasterBBBEEDetails] ([MasterBBBEEDetailsID])
GO
ALTER TABLE [dbo].[MasterBBBEEElements] CHECK CONSTRAINT [FK_MasterBBBEEElements_MasterBBBEEDetails]
GO
ALTER TABLE [dbo].[MasterBBBEEElements]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEElements_MDBBBEESectorElements] FOREIGN KEY([SectorElementsID])
REFERENCES [dbo].[MDBBBEESectorElements] ([SectorElementsID])
GO
ALTER TABLE [dbo].[MasterBBBEEElements] CHECK CONSTRAINT [FK_MasterBBBEEElements_MDBBBEESectorElements]
GO

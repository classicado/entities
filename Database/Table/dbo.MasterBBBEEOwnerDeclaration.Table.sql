USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBBBEEOwnerDeclaration]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBBBEEOwnerDeclaration](
	[MasterBBBEEOwnerDeclarationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterBBBEEDetailsID] [int] NOT NULL,
	[MasterOwnershipID] [int] NOT NULL,
	[IsConnectedToState] [bit] NOT NULL,
	[PercTimeDevotedToFirm] [numeric](18, 2) NOT NULL,
	[OrganOfState] [varchar](500) NOT NULL,
	[NatureOfRelationshipID] [int] NOT NULL,
	[IsConvictedByCourtOfLaw] [bit] NOT NULL,
	[ConvictedByCourtOfLawDescription] [varchar](500) NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
 CONSTRAINT [PK_MasterBBBEEOwnerDeclaration] PRIMARY KEY CLUSTERED 
(
	[MasterBBBEEOwnerDeclarationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterBBBEEOwnerDeclaration]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEOwnerDeclaration_MasterBBBEEDetails] FOREIGN KEY([MasterBBBEEDetailsID])
REFERENCES [dbo].[MasterBBBEEDetails] ([MasterBBBEEDetailsID])
GO
ALTER TABLE [dbo].[MasterBBBEEOwnerDeclaration] CHECK CONSTRAINT [FK_MasterBBBEEOwnerDeclaration_MasterBBBEEDetails]
GO
ALTER TABLE [dbo].[MasterBBBEEOwnerDeclaration]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEOwnerDeclaration_MasterOwnership] FOREIGN KEY([MasterOwnershipID])
REFERENCES [dbo].[MasterOwnership] ([MasterOwnershipID])
GO
ALTER TABLE [dbo].[MasterBBBEEOwnerDeclaration] CHECK CONSTRAINT [FK_MasterBBBEEOwnerDeclaration_MasterOwnership]
GO
ALTER TABLE [dbo].[MasterBBBEEOwnerDeclaration]  WITH CHECK ADD  CONSTRAINT [FK_MasterBBBEEOwnerDeclaration_MDBBBEENatureOfRelationship] FOREIGN KEY([NatureOfRelationshipID])
REFERENCES [dbo].[MDBBBEENatureOfRelationship] ([NatureOfRelationshipID])
GO
ALTER TABLE [dbo].[MasterBBBEEOwnerDeclaration] CHECK CONSTRAINT [FK_MasterBBBEEOwnerDeclaration_MDBBBEENatureOfRelationship]
GO

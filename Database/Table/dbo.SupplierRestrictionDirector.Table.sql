USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierRestrictionDirector]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierRestrictionDirector](
	[SupplierRestrictionDirectorID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[PersonIDNumber] [varchar](200) NOT NULL,
	[FirstName] [varchar](200) NULL,
	[LastName] [varchar](200) NULL,
	[SupplierRestrictionID] [int] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[IsActive] [bit] NULL,
	[EditDate] [datetime] NULL,
	[EditUserID] [datetime] NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[IDTypeID] [int] NULL,
	[MasterOwnerShipID] [int] NULL,
	[RemoveRestriction] [int] NULL,
	[RemovalEffectiveDate] [datetime] NULL,
	[RemovalReasonID] [int] NULL,
	[MDSupplierRestrictionStatusID] [int] NULL,
 CONSTRAINT [PK_SupplierRestrictionDirector] PRIMARY KEY CLUSTERED 
(
	[SupplierRestrictionDirectorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SupplierRestrictionDirector]  WITH CHECK ADD  CONSTRAINT [FK_SupplierRestrictionDirector_SupplierRestriction] FOREIGN KEY([SupplierRestrictionID])
REFERENCES [dbo].[SupplierRestriction] ([SupplierRestrictionID])
GO
ALTER TABLE [dbo].[SupplierRestrictionDirector] CHECK CONSTRAINT [FK_SupplierRestrictionDirector_SupplierRestriction]
GO

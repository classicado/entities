USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierRestrictionFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierRestrictionFile](
	[SupplierRestrictionFileID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[CreatedUserId] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[IsActive] [bit] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[FileSize] [int] NULL,
	[FileURL] [varchar](500) NULL,
	[SupplierRestrictionID] [int] NULL,
	[MDSupplierRestrictionStatusID] [int] NULL,
	[CategoryID] [int] NULL,
 CONSTRAINT [PK_SupplierRestrictionFile] PRIMARY KEY CLUSTERED 
(
	[SupplierRestrictionFileID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SupplierRestrictionFile]  WITH CHECK ADD  CONSTRAINT [FK_SupplierRestrictionFile_SupplierRestriction] FOREIGN KEY([SupplierRestrictionID])
REFERENCES [dbo].[SupplierRestriction] ([SupplierRestrictionID])
GO
ALTER TABLE [dbo].[SupplierRestrictionFile] CHECK CONSTRAINT [FK_SupplierRestrictionFile_SupplierRestriction]
GO

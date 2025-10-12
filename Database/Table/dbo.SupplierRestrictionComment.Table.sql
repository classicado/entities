USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierRestrictionComment]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierRestrictionComment](
	[SupplierRestrictionCommentID] [int] NOT NULL,
	[CreatedUserId] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[Comment] [varchar](max) NOT NULL,
	[SupplierRestrictionID] [int] NULL,
 CONSTRAINT [PK_SupplierRestrictionComment] PRIMARY KEY CLUSTERED 
(
	[SupplierRestrictionCommentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
ALTER TABLE [dbo].[SupplierRestrictionComment]  WITH CHECK ADD  CONSTRAINT [FK_SupplierRestrictionComment_SupplierRestriction] FOREIGN KEY([SupplierRestrictionID])
REFERENCES [dbo].[SupplierRestriction] ([SupplierRestrictionID])
GO
ALTER TABLE [dbo].[SupplierRestrictionComment] CHECK CONSTRAINT [FK_SupplierRestrictionComment_SupplierRestriction]
GO

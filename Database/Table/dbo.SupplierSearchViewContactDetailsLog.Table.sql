USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierSearchViewContactDetailsLog]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierSearchViewContactDetailsLog](
	[SupplierSearchViewContactDetailsLogID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[ViewerUserID] [int] NULL,
	[ViewerOosID] [int] NULL,
	[ViewedSupplierNumber] [varchar](225) NULL,
	[PreferedContactName] [varchar](225) NULL,
	[PreferedContactSurname] [varchar](225) NULL,
	[PreferedContactEmail] [varchar](225) NULL,
	[PreferedContactCellphone] [varchar](225) NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[Deleted] [bit] NOT NULL,
 CONSTRAINT [PK_SupplierSearchViewContactDetailsLog] PRIMARY KEY CLUSTERED 
(
	[SupplierSearchViewContactDetailsLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SupplierSearchViewContactDetailsLog] ADD  DEFAULT ((0)) FOR [Deleted]
GO

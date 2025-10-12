USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterSupplierFlagDetail]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterSupplierFlagDetail](
	[MasterSupplierFlagDetailID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterSupplierFlagID] [int] NOT NULL,
	[SupplierFlagDetailID] [int] NOT NULL,
	[Value] [varchar](max) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[EditUser] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
 CONSTRAINT [PK_MasterSupplierFlagDetail] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierFlagDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [CentralSupplierMaster_Prod_MasterSupplierFlagDetail]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [CentralSupplierMaster_Prod_MasterSupplierFlagDetail] ON [dbo].[MasterSupplierFlagDetail]
(
	[MasterSupplierFlagID] ASC
)
INCLUDE([MasterSupplierFlagDetailID],[Value]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterSupplierFlagDetail]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierFlagDetail_MasterSupplierFlag] FOREIGN KEY([MasterSupplierFlagID])
REFERENCES [dbo].[MasterSupplierFlag] ([MasterSupplierFlagID])
GO
ALTER TABLE [dbo].[MasterSupplierFlagDetail] CHECK CONSTRAINT [FK_MasterSupplierFlagDetail_MasterSupplierFlag]
GO
ALTER TABLE [dbo].[MasterSupplierFlagDetail]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierFlagDetail_MDSupplierFlagDetail] FOREIGN KEY([SupplierFlagDetailID])
REFERENCES [dbo].[MDSupplierFlagDetail] ([SupplierFlagDetailID])
GO
ALTER TABLE [dbo].[MasterSupplierFlagDetail] CHECK CONSTRAINT [FK_MasterSupplierFlagDetail_MDSupplierFlagDetail]
GO

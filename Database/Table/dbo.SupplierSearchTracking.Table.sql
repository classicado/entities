USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierSearchTracking]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierSearchTracking](
	[SupplierSearchTrackingID] [int] IDENTITY(1,1) NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierNumber] [varchar](11) NULL,
	[SearchCount] [int] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
 CONSTRAINT [PK_SupplierSearchTracking] PRIMARY KEY CLUSTERED 
(
	[SupplierSearchTrackingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

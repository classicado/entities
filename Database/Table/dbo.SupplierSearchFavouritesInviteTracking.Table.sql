USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierSearchFavouritesInviteTracking]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierSearchFavouritesInviteTracking](
	[SupplierSearchFavouritesInviteTrackingID] [uniqueidentifier] NOT NULL,
	[FromMasterSupplierIdentificationID] [int] NOT NULL,
	[ToMasterSupplierIdentificationID] [int] NOT NULL,
	[ToMasterContactID] [int] NOT NULL,
	[FromMasterContactID] [int] NOT NULL,
	[TenderReferenceNumber] [varchar](50) NOT NULL,
	[LastSendDate] [datetime] NOT NULL,
 CONSTRAINT [PK_SupplierSearchFavouritesInviteTracking] PRIMARY KEY CLUSTERED 
(
	[SupplierSearchFavouritesInviteTrackingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

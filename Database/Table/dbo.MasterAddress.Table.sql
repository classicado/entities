USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterAddress]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterAddress](
	[MasterAddressID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[AddressTypeID] [int] NOT NULL,
	[CountryID] [int] NOT NULL,
	[ProvinceID] [int] NULL,
	[MunicipalityID] [int] NULL,
	[SuburbID] [int] NULL,
	[SameAsPostal] [bit] NOT NULL,
	[SameAsDelivery] [bit] NOT NULL,
	[SameAsPhysical] [bit] NOT NULL,
	[SameAsPayment] [bit] NOT NULL,
	[IsPreferred] [bit] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[AddressLine1] [varchar](50) NULL,
	[AddressLine2] [varchar](250) NULL,
	[PostalCode] [varchar](4) NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[CityID] [int] NULL,
	[WardID] [int] NULL,
	[DistrictID] [int] NULL,
	[AddressSource] [varchar](255) NULL,
 CONSTRAINT [PK_MasterAddress] PRIMARY KEY CLUSTERED 
(
	[MasterAddressID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterAddress_AddressTypeID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterAddress_AddressTypeID] ON [dbo].[MasterAddress]
(
	[AddressTypeID] ASC
)
INCLUDE([MasterAddressID],[CountryID],[ProvinceID],[MunicipalityID],[SuburbID],[CityID],[DistrictID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_MasterAddress_SuburbID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [idx_MasterAddress_SuburbID] ON [dbo].[MasterAddress]
(
	[SuburbID] ASC
)
INCLUDE([MasterAddressID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [INDEX_MasterAddress]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INDEX_MasterAddress] ON [dbo].[MasterAddress]
(
	[MasterAddressID] ASC,
	[CountryID] ASC,
	[DistrictID] ASC,
	[ProvinceID] ASC,
	[MunicipalityID] ASC,
	[CityID] ASC,
	[SuburbID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [INX_MasterAddress_CountryID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_MasterAddress_CountryID] ON [dbo].[MasterAddress]
(
	[CountryID] ASC
)
INCLUDE([MasterAddressID],[ProvinceID],[MunicipalityID],[SuburbID],[CityID],[DistrictID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterAddress_CountryID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAddress_CountryID] ON [dbo].[MasterAddress]
(
	[CountryID] ASC
)
INCLUDE([ProvinceID],[AddressLine2]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterAddress_Province]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAddress_Province] ON [dbo].[MasterAddress]
(
	[MasterAddressID] ASC
)
INCLUDE([ProvinceID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterAddress_ProvinceID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAddress_ProvinceID] ON [dbo].[MasterAddress]
(
	[ProvinceID] ASC
)
INCLUDE([MasterAddressID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterAddress_ProvinceID_2]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAddress_ProvinceID_2] ON [dbo].[MasterAddress]
(
	[ProvinceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterAddress]  WITH CHECK ADD  CONSTRAINT [FK_MasterAddress_MDAddressType] FOREIGN KEY([AddressTypeID])
REFERENCES [dbo].[MDAddressType] ([AddressTypeID])
GO
ALTER TABLE [dbo].[MasterAddress] CHECK CONSTRAINT [FK_MasterAddress_MDAddressType]
GO
ALTER TABLE [dbo].[MasterAddress]  WITH CHECK ADD  CONSTRAINT [FK_MasterAddress_MDCity] FOREIGN KEY([CountryID])
REFERENCES [dbo].[MDCity] ([CityID])
GO
ALTER TABLE [dbo].[MasterAddress] CHECK CONSTRAINT [FK_MasterAddress_MDCity]
GO
ALTER TABLE [dbo].[MasterAddress]  WITH CHECK ADD  CONSTRAINT [FK_MasterAddress_MDCountry] FOREIGN KEY([CountryID])
REFERENCES [dbo].[MDCountry] ([CountryID])
GO
ALTER TABLE [dbo].[MasterAddress] CHECK CONSTRAINT [FK_MasterAddress_MDCountry]
GO

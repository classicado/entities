USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterSupplierOrders]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterSupplierOrders](
	[MasterSupplierOrderID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierNumber] [varchar](11) NOT NULL,
	[OrderNumber] [varchar](50) NOT NULL,
	[OrderStatusID] [int] NULL,
	[GovernmentTypeID] [int] NOT NULL,
	[EnquiryName] [varchar](500) NULL,
	[EnquiryTelephone] [varchar](50) NULL,
	[DeliveryDecription] [varchar](500) NULL,
	[DeliveryAddressStreet] [varchar](50) NULL,
	[DeliveryAddressSuburb] [varchar](50) NULL,
	[DeliveryAddressCity] [varchar](50) NULL,
	[DeliveryAddressProvince] [varchar](50) NULL,
	[DeliveryAddressCountry] [varchar](50) NULL,
	[DeliveryAddressPostalCode] [varchar](4) NULL,
	[OrderDate] [datetime] NULL,
	[ExpectedDeliveryDate] [datetime] NULL,
	[TotalOrderAmount] [decimal](18, 2) NULL,
	[CreatedDate] [datetime] NULL,
	[EditedDated] [datetime] NULL,
	[SourceSystemID] [int] NULL,
	[BusinessKey] [varchar](50) NULL,
	[PublicOrderUrl] [varchar](1000) NULL,
 CONSTRAINT [PK_MasterOrders] PRIMARY KEY CLUSTERED 
(
	[MasterSupplierOrderID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [ix_MasterSupplierOrders_20230811_CDAB]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_MasterSupplierOrders_20230811_CDAB] ON [dbo].[MasterSupplierOrders]
(
	[GovernmentTypeID] ASC
)
INCLUDE([MasterSupplierIdentificationID],[OrderNumber],[OrderStatusID],[EnquiryName],[EnquiryTelephone],[DeliveryAddressStreet],[DeliveryAddressSuburb],[DeliveryAddressCity],[DeliveryAddressProvince],[DeliveryAddressCountry],[DeliveryAddressPostalCode],[ExpectedDeliveryDate],[CreatedDate],[BusinessKey],[PublicOrderUrl]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [missing_index_10_MasterSupplierOrders]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [missing_index_10_MasterSupplierOrders] ON [dbo].[MasterSupplierOrders]
(
	[MasterSupplierIdentificationID] ASC
)
INCLUDE([SupplierNumber],[OrderNumber],[OrderStatusID],[GovernmentTypeID],[EnquiryName],[EnquiryTelephone],[DeliveryDecription],[DeliveryAddressStreet],[DeliveryAddressSuburb],[DeliveryAddressCity],[DeliveryAddressProvince],[DeliveryAddressCountry],[DeliveryAddressPostalCode],[OrderDate],[ExpectedDeliveryDate],[TotalOrderAmount]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [missing_index_17]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [missing_index_17] ON [dbo].[MasterSupplierOrders]
(
	[MasterSupplierIdentificationID] ASC
)
INCLUDE([GovernmentTypeID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [missing_index_20]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [missing_index_20] ON [dbo].[MasterSupplierOrders]
(
	[MasterSupplierIdentificationID] ASC
)
INCLUDE([SupplierNumber],[OrderNumber],[OrderStatusID],[GovernmentTypeID],[EnquiryName],[EnquiryTelephone],[DeliveryAddressStreet],[DeliveryAddressSuburb],[DeliveryAddressCity],[DeliveryAddressProvince],[DeliveryAddressCountry],[DeliveryAddressPostalCode],[OrderDate],[ExpectedDeliveryDate],[TotalOrderAmount]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [missing_index_22_MasterSupplierOrders]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [missing_index_22_MasterSupplierOrders] ON [dbo].[MasterSupplierOrders]
(
	[MasterSupplierIdentificationID] ASC
)
INCLUDE([GovernmentTypeID],[TotalOrderAmount]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterSupplierOrders]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierOrders_MasterSupplierIdentification] FOREIGN KEY([MasterSupplierIdentificationID])
REFERENCES [dbo].[MasterSupplierIdentification] ([MasterSupplierIdentificationID])
GO
ALTER TABLE [dbo].[MasterSupplierOrders] CHECK CONSTRAINT [FK_MasterSupplierOrders_MasterSupplierIdentification]
GO
ALTER TABLE [dbo].[MasterSupplierOrders]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierOrders_MDGovernmentType] FOREIGN KEY([GovernmentTypeID])
REFERENCES [dbo].[MDGovernmentType] ([GovernmentTypeID])
GO
ALTER TABLE [dbo].[MasterSupplierOrders] CHECK CONSTRAINT [FK_MasterSupplierOrders_MDGovernmentType]
GO
ALTER TABLE [dbo].[MasterSupplierOrders]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierOrders_MDOrderStatus] FOREIGN KEY([OrderStatusID])
REFERENCES [dbo].[MDOrderStatus] ([OrderStatusID])
GO
ALTER TABLE [dbo].[MasterSupplierOrders] CHECK CONSTRAINT [FK_MasterSupplierOrders_MDOrderStatus]
GO
ALTER TABLE [dbo].[MasterSupplierOrders]  WITH CHECK ADD  CONSTRAINT [FK_MasterSupplierOrders_MDSourceSystem] FOREIGN KEY([SourceSystemID])
REFERENCES [dbo].[MDSourceSystem] ([SourceSystemID])
GO
ALTER TABLE [dbo].[MasterSupplierOrders] CHECK CONSTRAINT [FK_MasterSupplierOrders_MDSourceSystem]
GO

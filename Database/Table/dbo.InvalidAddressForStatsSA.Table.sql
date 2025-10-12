USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[InvalidAddressForStatsSA]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[InvalidAddressForStatsSA](
	[InvalidAddressForStatsSAID] [int] IDENTITY(1,1) NOT NULL,
	[UserID] [int] NULL,
	[MasterSupplierIdentificationID] [int] NULL,
	[SupplierNumber] [varchar](200) NULL,
	[CreatedDate] [datetime] NOT NULL,
	[Name] [varchar](200) NULL,
	[Surname] [varchar](200) NULL,
	[EmailAddress] [varchar](200) NULL,
	[Contactnumber] [varchar](200) NULL,
	[AddressLine1] [varchar](200) NULL,
	[AddressLine2] [varchar](200) NULL,
	[Province] [varchar](200) NULL,
	[District] [varchar](200) NULL,
	[Municipality] [varchar](200) NULL,
	[City] [varchar](200) NULL,
	[Suburb] [varchar](200) NULL,
	[Ward] [varchar](200) NULL,
	[PostalCode] [varchar](200) NULL,
	[GPSCoordinate] [varchar](200) NULL,
	[DateSentToStatsSA] [datetime] NULL
) ON [PRIMARY]
GO

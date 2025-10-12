USE [CentralSupplierMaster_Prod]
GO
/****** Object:  UserDefinedTableType [dbo].[LinkSupplierRFQLogType]    Script Date: 2025-10-12 12:09:39 PM ******/
CREATE TYPE [dbo].[LinkSupplierRFQLogType] AS TABLE(
	[LinkSupplierRFQID] [int] NOT NULL,
	[RFQID] [int] NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[MDSupplierRFQStatusID] [int] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[SearchUserID] [int] NOT NULL,
	[RowNumber] [bigint] NOT NULL,
	[SearchDateTime] [datetime] NOT NULL,
	[SupplierNumber] [varchar](20) NOT NULL,
	[LegalName] [varchar](500) NULL,
	[TradingName] [varchar](500) NULL,
	[Name] [varchar](150) NULL,
	[Surname] [varchar](150) NULL,
	[EmailAddress] [varchar](150) NULL,
	[CellphoneNumber] [varchar](30) NULL,
	[Awarded] [bit] NULL,
	[PriceQuoted] [decimal](18, 2) NULL,
	[RFQAwarded] [bit] NULL,
	[RespondToThisRFQ] [bit] NULL,
	[Viewed] [bit] NULL,
	[ReasonForNoResponseID] [int] NULL,
	[ResponseReceived] [bit] NULL
)
GO

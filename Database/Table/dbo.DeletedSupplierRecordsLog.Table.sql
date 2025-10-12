USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[DeletedSupplierRecordsLog]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DeletedSupplierRecordsLog](
	[DeletedSupplierRecordsLogID] [int] IDENTITY(1,1) NOT NULL,
	[MasterSupplierIdentificationID] [int] NOT NULL,
	[SupplierNumber] [varchar](11) NULL,
	[SupplierInactiveReason] [varchar](60) NULL,
	[IsActive] [bit] NOT NULL,
	[SupplierInactiveDate] [datetime] NULL,
	[CreateUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[MDsupplierstateID] [int] NULL,
 CONSTRAINT [PK_DeletedSupplierRecordsLog] PRIMARY KEY CLUSTERED 
(
	[DeletedSupplierRecordsLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

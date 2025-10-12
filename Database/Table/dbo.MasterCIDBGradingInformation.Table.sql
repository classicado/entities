USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterCIDBGradingInformation]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterCIDBGradingInformation](
	[MasterCIDBGradingInformationID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterAccreditationID] [int] NOT NULL,
	[StatusText] [varchar](50) NULL,
	[ContractorName] [varchar](500) NOT NULL,
	[ContractorCRSNumber] [varchar](50) NOT NULL,
	[ContractorRegistrationNumber] [varchar](50) NOT NULL,
	[ProvinceText] [varchar](100) NULL,
	[ContactPersonName] [varchar](500) NULL,
	[ContactPersonEmailAddress] [varchar](100) NULL,
	[ContactPersonTelephone] [varchar](20) NULL,
	[Action] [varchar](250) NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[IsPotentiallyEmerging] [bit] NOT NULL,
 CONSTRAINT [PK_MasterCIDBGradingInformation] PRIMARY KEY CLUSTERED 
(
	[MasterCIDBGradingInformationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [NCI_CentralSupplierMaster_Prod_MasterCIDBGradingInformation]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [NCI_CentralSupplierMaster_Prod_MasterCIDBGradingInformation] ON [dbo].[MasterCIDBGradingInformation]
(
	[MasterAccreditationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterCIDBGradingInformation]  WITH CHECK ADD  CONSTRAINT [FK_MasterCIDBGradingInformation_MasterAccreditation] FOREIGN KEY([MasterAccreditationID])
REFERENCES [dbo].[MasterAccreditation] ([MasterAccreditationID])
GO
ALTER TABLE [dbo].[MasterCIDBGradingInformation] CHECK CONSTRAINT [FK_MasterCIDBGradingInformation_MasterAccreditation]
GO

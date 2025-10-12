USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterAddressPOAFile]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterAddressPOAFile](
	[MasterAddressFileID] [int] IDENTITY(1,1) NOT NULL,
	[MasterAddressID] [int] NULL,
	[AddressDocumentTypeId] [int] NULL,
	[Name] [varchar](255) NULL,
	[FileSize] [int] NULL,
	[UploadedBy] [varchar](255) NULL,
	[FileSizeKB] [varchar](255) NULL,
	[FileURL] [varchar](255) NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[Deleted] [bit] NULL,
	[Verified] [bit] NULL,
	[DateOnPOA] [datetime] NULL,
	[ExpiryOfPOA] [datetime] NULL,
	[IsPOACertifiedByCommissionerOfOath] [bit] NULL,
	[CommissionerOfOathName] [varchar](255) NULL,
	[POASignedByOnDate] [datetime] NULL,
	[Comment] [varchar](500) NULL,
	[DeletedByUserID] [int] NULL,
	[DeletedDate] [datetime] NULL,
	[IsDeskValidated] [bit] NULL,
	[DeskValidationDate] [datetime] NULL,
	[DeskValidatedByOosID] [int] NULL,
	[DeskValidationStatus] [varchar](255) NULL,
	[MDValidationStatusID] [int] NULL,
	[IsThirdPartyVerified] [bit] NULL,
	[ThirdPartyVerificationDate] [datetime] NULL,
	[IsSiteVisitVerified] [bit] NULL,
	[SiteVisitVerificationDate] [datetime] NULL,
	[IsActive] [bit] NULL,
	[DocumentValidationID] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[MasterAddressFileID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterAddressPOAFile_Performance]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAddressPOAFile_Performance] ON [dbo].[MasterAddressPOAFile]
(
	[MasterAddressID] ASC
)
INCLUDE([CreatedDate],[IsDeskValidated],[MDValidationStatusID],[Deleted]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterAddressPOAFile_Validation]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterAddressPOAFile_Validation] ON [dbo].[MasterAddressPOAFile]
(
	[IsDeskValidated] ASC,
	[MDValidationStatusID] ASC,
	[CreatedDate] ASC
)
INCLUDE([MasterAddressID],[Deleted]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_RequestAddressPOAFile_MasterAddressID_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_RequestAddressPOAFile_MasterAddressID_] ON [dbo].[MasterAddressPOAFile]
(
	[MasterAddressID] ASC,
	[Deleted] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterAddressPOAFile] ADD  DEFAULT ((0)) FOR [IsDeskValidated]
GO
ALTER TABLE [dbo].[MasterAddressPOAFile] ADD  DEFAULT ((0)) FOR [IsThirdPartyVerified]
GO
ALTER TABLE [dbo].[MasterAddressPOAFile] ADD  DEFAULT ((0)) FOR [IsSiteVisitVerified]
GO

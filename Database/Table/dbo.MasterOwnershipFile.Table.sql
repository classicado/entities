USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterOwnershipFile]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterOwnershipFile](
	[MasterOwnershipFileID] [int] IDENTITY(1,1) NOT NULL,
	[MasterOwnershipID] [int] NULL,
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
	[SupportingDocumentTypeID] [varchar](50) NULL,
	[IsActive] [bit] NULL,
	[DocumentValidationID] [int] NULL,
 CONSTRAINT [PK_MasterOwnershipFile] PRIMARY KEY CLUSTERED 
(
	[MasterOwnershipFileID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [ix_MasterOwnershipFile_MasterOwnershipID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [ix_MasterOwnershipFile_MasterOwnershipID] ON [dbo].[MasterOwnershipFile]
(
	[MasterOwnershipID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_MasterOwnershipFile_Performance]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnershipFile_Performance] ON [dbo].[MasterOwnershipFile]
(
	[MasterOwnershipID] ASC
)
INCLUDE([CreatedDate],[IsDeskValidated],[MDValidationStatusID],[SupportingDocumentTypeID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_MasterOwnershipFile_Validation]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_MasterOwnershipFile_Validation] ON [dbo].[MasterOwnershipFile]
(
	[IsDeskValidated] ASC,
	[MDValidationStatusID] ASC,
	[SupportingDocumentTypeID] ASC
)
INCLUDE([MasterOwnershipID],[CreatedDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 80, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

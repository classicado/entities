USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterBBBEEFile]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterBBBEEFile](
	[MasterBBBEEFileID] [int] IDENTITY(1,1) NOT NULL,
	[MasterBBBEEDetailsID] [int] NULL,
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
	[SubmitDate] [datetime] NULL,
	[CertificateTypeID] [int] NULL,
	[MDValidationStatusID] [bit] NULL,
	[IsActive] [bit] NULL,
	[DocumentValidationID] [int] NULL,
 CONSTRAINT [PK_MasterBBBEEFile] PRIMARY KEY CLUSTERED 
(
	[MasterBBBEEFileID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

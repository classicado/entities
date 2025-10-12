USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierRestrictionEmails]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierRestrictionEmails](
	[SupplierRestrictionEmailsID] [int] IDENTITY(1,1) NOT NULL,
	[SupplierRetrictionID] [int] NULL,
	[EmailAddress] [nvarchar](50) NULL,
 CONSTRAINT [PK_SupplierRestrictionEmails] PRIMARY KEY CLUSTERED 
(
	[SupplierRestrictionEmailsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

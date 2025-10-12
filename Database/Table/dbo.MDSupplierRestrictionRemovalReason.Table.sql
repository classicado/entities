USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDSupplierRestrictionRemovalReason]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDSupplierRestrictionRemovalReason](
	[MDSupplierRestrictionRemovalReasonID] [int] NOT NULL,
	[CreatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[Deleted] [bit] NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[Code] [varchar](50) NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[Reason] [varchar](500) NULL,
 CONSTRAINT [PK_MDSupplierRestrictionRemovalReason] PRIMARY KEY CLUSTERED 
(
	[MDSupplierRestrictionRemovalReasonID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

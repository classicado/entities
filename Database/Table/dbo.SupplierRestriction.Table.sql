USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SupplierRestriction]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SupplierRestriction](
	[SupplierRestrictionID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[GMCRefNumber] [varchar](100) NULL,
	[PeriodFrom] [datetime] NULL,
	[PeriodTo] [datetime] NULL,
	[MDSupplierRestrictionStatusID] [int] NULL,
	[MDGovermentTypeID] [int] NULL,
	[CompanyIDNumber] [varchar](100) NULL,
	[LegalName] [varchar](500) NULL,
	[TradingName] [varchar](500) NULL,
	[SupplierType] [varchar](100) NULL,
	[CreatedUserID] [int] NULL,
	[CreatedDate] [datetime] NULL,
	[EditUserID] [int] NULL,
	[EditDate] [datetime] NULL,
	[IsActive] [bit] NULL,
	[Deleted] [bit] NULL,
	[SupplierNumber] [varchar](20) NULL,
	[MDSupplierRestrictionTypeID] [int] NOT NULL,
	[IdentificationNumber] [varchar](50) NOT NULL,
	[MDSupplierRestrictionRejectionReasonID] [int] NULL,
	[IDTypeId] [int] NULL,
	[SupplierSubType] [varchar](500) NULL,
	[AuthorisedBy] [varchar](500) NULL,
	[AuthorisedDate] [datetime] NULL,
	[MDAuthorizerRejectionReasonID] [int] NULL,
	[DateInstruction] [datetime] NULL,
	[ConfirmSupplierRemoval] [bit] NULL,
	[DateRemoval] [datetime] NULL,
	[ApplyToAllDate] [int] NULL,
	[ApplyToAllReason] [int] NULL,
	[RemovalEffectiveDate] [datetime] NULL,
	[MDSupplierRestrictionRemovalReasonID] [int] NULL,
	[UploadData] [int] NULL,
 CONSTRAINT [PK_SupplierRestriction] PRIMARY KEY CLUSTERED 
(
	[SupplierRestrictionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SupplierRestriction]  WITH CHECK ADD FOREIGN KEY([MDAuthorizerRejectionReasonID])
REFERENCES [dbo].[MDAuthorizerRejectionReason] ([MDAuthorizerRejectionReasonID])
GO
ALTER TABLE [dbo].[SupplierRestriction]  WITH CHECK ADD  CONSTRAINT [FK_SupplierRestriction_MDGovernmentType] FOREIGN KEY([MDGovermentTypeID])
REFERENCES [dbo].[MDGovernmentType] ([GovernmentTypeID])
GO
ALTER TABLE [dbo].[SupplierRestriction] CHECK CONSTRAINT [FK_SupplierRestriction_MDGovernmentType]
GO
ALTER TABLE [dbo].[SupplierRestriction]  WITH CHECK ADD  CONSTRAINT [FK_SupplierRestriction_MDSupplierRestrictionRejectionReason] FOREIGN KEY([MDSupplierRestrictionRejectionReasonID])
REFERENCES [dbo].[MDSupplierRestrictionRejectionReason] ([MDSupplierRestrictionRejectionReasonID])
GO
ALTER TABLE [dbo].[SupplierRestriction] CHECK CONSTRAINT [FK_SupplierRestriction_MDSupplierRestrictionRejectionReason]
GO
ALTER TABLE [dbo].[SupplierRestriction]  WITH CHECK ADD  CONSTRAINT [FK_SupplierRestriction_MDSupplierRestrictionStatus] FOREIGN KEY([MDSupplierRestrictionStatusID])
REFERENCES [dbo].[MDSupplierRestrictionStatus] ([MDSupplierRestrictionStatusID])
ON UPDATE CASCADE
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[SupplierRestriction] CHECK CONSTRAINT [FK_SupplierRestriction_MDSupplierRestrictionStatus]
GO
ALTER TABLE [dbo].[SupplierRestriction]  WITH CHECK ADD  CONSTRAINT [FK_SupplierRestriction_MDSupplierRestrictionType] FOREIGN KEY([MDSupplierRestrictionTypeID])
REFERENCES [dbo].[MDSupplierRestrictionType] ([MDSupplierRestrictionTypeID])
GO
ALTER TABLE [dbo].[SupplierRestriction] CHECK CONSTRAINT [FK_SupplierRestriction_MDSupplierRestrictionType]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemDuplicateIndicator]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemDuplicateIndicator](
	[SystemDuplicateIndicatorID] [int] NOT NULL,
	[SupplierSubClassification] [bit] NOT NULL,
	[SAIDNumber] [bit] NOT NULL,
	[ForeignIDNumber] [bit] NOT NULL,
	[ForeignPassportNumber] [bit] NOT NULL,
	[WorkPermitNumber] [bit] NOT NULL,
	[SACompanyOrCCRegNumber] [bit] NOT NULL,
	[ForeignCompanyRegNumber] [bit] NOT NULL,
	[InternationalSecuritiesIdentificationNumber] [bit] NOT NULL,
	[SATrustRegNumber] [bit] NOT NULL,
	[ForeignTrustRegNumber] [bit] NOT NULL,
	[LegalName] [bit] NOT NULL,
	[DuplicateNotification] [varchar](500) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[LinkIndicatorID] [int] NOT NULL,
	[TradingName] [bit] NOT NULL,
	[NonProfitOrganisation] [bit] NOT NULL,
	[NonProfitOrganisationNumber] [bit] NOT NULL,
	[OoSIDNumber] [bit] NOT NULL,
 CONSTRAINT [PK_SystemDuplicateIndicator] PRIMARY KEY CLUSTERED 
(
	[SystemDuplicateIndicatorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SystemDuplicateIndicator] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[SystemDuplicateIndicator] ADD  CONSTRAINT [DefaultTradingNameValue]  DEFAULT ((0)) FOR [TradingName]
GO
ALTER TABLE [dbo].[SystemDuplicateIndicator] ADD  DEFAULT ((0)) FOR [NonProfitOrganisation]
GO
ALTER TABLE [dbo].[SystemDuplicateIndicator] ADD  DEFAULT ((0)) FOR [NonProfitOrganisationNumber]
GO
ALTER TABLE [dbo].[SystemDuplicateIndicator] ADD  DEFAULT ((0)) FOR [OoSIDNumber]
GO
ALTER TABLE [dbo].[SystemDuplicateIndicator]  WITH CHECK ADD  CONSTRAINT [FK_SystemDuplicateIndicator_LinkIndicator] FOREIGN KEY([LinkIndicatorID])
REFERENCES [dbo].[LinkIndicator] ([LinkIndicatorID])
GO
ALTER TABLE [dbo].[SystemDuplicateIndicator] CHECK CONSTRAINT [FK_SystemDuplicateIndicator_LinkIndicator]
GO

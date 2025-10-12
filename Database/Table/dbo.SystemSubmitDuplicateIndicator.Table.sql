USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemSubmitDuplicateIndicator]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemSubmitDuplicateIndicator](
	[SystemSubmitDuplicateIndicatorID] [int] NOT NULL,
	[LegalName] [bit] NOT NULL,
	[PAYE] [bit] NOT NULL,
	[VATNumber] [bit] NOT NULL,
	[IncomeTaxRefNumber] [bit] NOT NULL,
	[BankAccountNumber] [bit] NOT NULL,
	[Suburb] [bit] NOT NULL,
	[SubmitDuplicateNotification] [varchar](500) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[LinkIndicatorID] [int] NOT NULL,
 CONSTRAINT [PK_SystemSubmitDuplicateIndicator] PRIMARY KEY CLUSTERED 
(
	[SystemSubmitDuplicateIndicatorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [INX_SystemSubmitDuplicateIndicator_LinkIndicatorID]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [INX_SystemSubmitDuplicateIndicator_LinkIndicatorID] ON [dbo].[SystemSubmitDuplicateIndicator]
(
	[LinkIndicatorID] ASC
)
INCLUDE([LegalName],[PAYE],[VATNumber],[IncomeTaxRefNumber],[BankAccountNumber],[Suburb],[SubmitDuplicateNotification]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SystemSubmitDuplicateIndicator] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[SystemSubmitDuplicateIndicator]  WITH CHECK ADD  CONSTRAINT [FK_SystemSubmitDuplicateIndicator_LinkIndicator] FOREIGN KEY([LinkIndicatorID])
REFERENCES [dbo].[LinkIndicator] ([LinkIndicatorID])
GO
ALTER TABLE [dbo].[SystemSubmitDuplicateIndicator] CHECK CONSTRAINT [FK_SystemSubmitDuplicateIndicator_LinkIndicator]
GO

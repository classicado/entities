USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDDaysElapseToNextTaxValidation]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDDaysElapseToNextTaxValidation](
	[TaxValidationID] [int] NOT NULL,
	[TaxDays] [int] NOT NULL,
	[Code] [varchar](5) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MDDaysElapseToNextTaxValidation] PRIMARY KEY CLUSTERED 
(
	[TaxValidationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IDX_MDDaysElapseToNextTaxValidation_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDDaysElapseToNextTaxValidation_TrackChanges] ON [dbo].[MDDaysElapseToNextTaxValidation]
(
	[TaxDays] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDDaysElapseToNextTaxValidation] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDDaysElapseToNextTaxValidation] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO

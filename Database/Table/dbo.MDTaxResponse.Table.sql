USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDTaxResponse]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDTaxResponse](
	[TaxResponsesID] [int] NOT NULL,
	[Code] [varchar](5) NULL,
	[Name] [varchar](100) NOT NULL,
	[OverallStatus] [varchar](100) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
 CONSTRAINT [PK_MDTaxResponse] PRIMARY KEY CLUSTERED 
(
	[TaxResponsesID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDTaxResponse] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDTaxResponse] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO

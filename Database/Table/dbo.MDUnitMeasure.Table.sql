USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDUnitMeasure]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDUnitMeasure](
	[MDUnitMeasureId] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[Code] [varchar](50) NULL,
	[Description] [varchar](200) NULL,
	[LongDescription] [varchar](1000) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NULL,
 CONSTRAINT [PK_UnitMeasure] PRIMARY KEY CLUSTERED 
(
	[MDUnitMeasureId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDUnitMeasure] ADD  DEFAULT ((0)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDUnitMeasure] ADD  DEFAULT (getdate()) FOR [EffectiveDate]
GO

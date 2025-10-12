USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemSectorElementsCharterScoreThresholdBBBEE]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemSectorElementsCharterScoreThresholdBBBEE](
	[SystemSectorElementsCharterScoreThresholdID] [int] NOT NULL,
	[SectorElementsID] [int] NOT NULL,
	[SectorCharterID] [int] NOT NULL,
	[EnterpriseTypeID] [int] NOT NULL,
	[OldTotalScoreMax] [int] NULL,
	[OldBonusScoreMax] [int] NULL,
	[NewTotalScoreMax] [int] NOT NULL,
	[NewBonusScoreMax] [int] NOT NULL,
	[IsActive] [bit] NOT NULL,
 CONSTRAINT [PK_SystemSectorElementsCharterScoreThresholdBBBEE] PRIMARY KEY CLUSTERED 
(
	[SystemSectorElementsCharterScoreThresholdID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SystemSectorElementsCharterScoreThresholdBBBEE] ADD  DEFAULT ((1)) FOR [IsActive]
GO

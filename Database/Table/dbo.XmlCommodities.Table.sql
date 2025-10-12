USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[XmlCommodities]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[XmlCommodities](
	[SegmentCode] [varchar](25) NOT NULL,
	[SegmentName] [varchar](800) NOT NULL,
	[FamilyCode] [varchar](25) NOT NULL,
	[FamilyName] [varchar](800) NOT NULL,
	[ClassCode] [varchar](25) NOT NULL,
	[ClassName] [varchar](800) NOT NULL,
	[CommodityCode] [varchar](25) NOT NULL,
	[CommodityName] [varchar](800) NOT NULL,
	[Commodityid] [int] NOT NULL,
 CONSTRAINT [PK_XmlCommodities] PRIMARY KEY CLUSTERED 
(
	[Commodityid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

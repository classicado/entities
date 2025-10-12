USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkSubsetAction]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkSubsetAction](
	[RequestSubsetID] [int] NOT NULL,
	[RequestActionID] [int] NOT NULL,
 CONSTRAINT [PK_LinkSubsetAction] PRIMARY KEY CLUSTERED 
(
	[RequestSubsetID] ASC,
	[RequestActionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemBusinessActionTerm]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemBusinessActionTerm](
	[BusinessActionTermID] [int] NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[ServiceAction] [varchar](500) NOT NULL,
 CONSTRAINT [PK_SystemBusinessActionTerm] PRIMARY KEY CLUSTERED 
(
	[BusinessActionTermID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

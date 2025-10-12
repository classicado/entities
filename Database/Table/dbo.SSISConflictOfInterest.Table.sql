USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SSISConflictOfInterest]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SSISConflictOfInterest](
	[OosIDNumber] [varchar](50) NULL,
	[OosForeignIDNumber] [varchar](50) NULL,
	[OosWorkPermitNumber] [varchar](50) NULL,
	[OosForeignPassportNumber] [varchar](50) NULL
) ON [PRIMARY]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[tmp_commupgprogress]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tmp_commupgprogress](
	[at] [datetime] NULL,
	[msg] [nvarchar](max) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
ALTER TABLE [dbo].[tmp_commupgprogress] ADD  DEFAULT (getdate()) FOR [at]
GO

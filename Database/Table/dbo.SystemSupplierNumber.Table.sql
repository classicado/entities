USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SystemSupplierNumber]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SystemSupplierNumber](
	[SystemSupplierNumberID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[SecondNumber] [int] NOT NULL,
	[FirstNumber] [varchar](4) NOT NULL,
	[CreatedDate] [datetime] NULL,
 CONSTRAINT [PK_SystemSupplierNumberID] PRIMARY KEY CLUSTERED 
(
	[SystemSupplierNumberID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SystemSupplierNumber] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO

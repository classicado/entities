USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDCommunicationType]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDCommunicationType](
	[CommunicationTypeID] [int] NOT NULL,
	[Name] [varchar](500) NULL,
	[IsActive] [bit] NOT NULL,
	[Code] [varchar](10) NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[EventCode] [varchar](500) NULL,
 CONSTRAINT [PK_MDCommunicationType] PRIMARY KEY CLUSTERED 
(
	[CommunicationTypeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDCommunicationType] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDCommunicationType] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO

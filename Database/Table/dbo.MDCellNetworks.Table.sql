USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDCellNetworks]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDCellNetworks](
	[NetworkID] [int] NOT NULL,
	[Description] [varchar](500) NOT NULL,
	[NetworkCode] [varchar](50) NOT NULL,
	[EventCode] [varchar](500) NOT NULL,
	[CountryID] [int] NOT NULL,
 CONSTRAINT [PK_MDCellNetworks] PRIMARY KEY CLUSTERED 
(
	[NetworkID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDCellNetworks_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDCellNetworks_TrackChanges] ON [dbo].[MDCellNetworks]
(
	[Description] ASC
)
INCLUDE([NetworkCode],[EventCode],[CountryID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDCellNetworks]  WITH CHECK ADD  CONSTRAINT [FK_MDCellNetworks_MDCountry] FOREIGN KEY([CountryID])
REFERENCES [dbo].[MDCountry] ([CountryID])
GO
ALTER TABLE [dbo].[MDCellNetworks] CHECK CONSTRAINT [FK_MDCellNetworks_MDCountry]
GO

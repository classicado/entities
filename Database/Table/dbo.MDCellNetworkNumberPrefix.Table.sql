USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDCellNetworkNumberPrefix]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDCellNetworkNumberPrefix](
	[NumberPrefixID] [int] NOT NULL,
	[NetworkID] [int] NOT NULL,
	[Prefix] [varchar](100) NOT NULL,
 CONSTRAINT [PK_MDCellNetworkNumberPrefix] PRIMARY KEY CLUSTERED 
(
	[NumberPrefixID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IDX_MDCellNetworkNumberPrefix_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDCellNetworkNumberPrefix_TrackChanges] ON [dbo].[MDCellNetworkNumberPrefix]
(
	[NetworkID] ASC
)
INCLUDE([Prefix]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDCellNetworkNumberPrefix]  WITH CHECK ADD  CONSTRAINT [FK_MDCellNetworkNumberPrefix_MDCellNetworks] FOREIGN KEY([NetworkID])
REFERENCES [dbo].[MDCellNetworks] ([NetworkID])
GO
ALTER TABLE [dbo].[MDCellNetworkNumberPrefix] CHECK CONSTRAINT [FK_MDCellNetworkNumberPrefix_MDCellNetworks]
GO

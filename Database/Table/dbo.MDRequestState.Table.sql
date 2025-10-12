USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDRequestState]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDRequestState](
	[RequestStateID] [int] NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[Description] [varchar](250) NULL,
	[IsActive] [bit] NOT NULL,
	[TaxDescription] [varchar](250) NULL,
	[UserSupplierLimitDescription] [varchar](250) NULL,
 CONSTRAINT [PK_MDRequestState] PRIMARY KEY CLUSTERED 
(
	[RequestStateID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDRequestState_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDRequestState_TrackChanges] ON [dbo].[MDRequestState]
(
	[Name] ASC
)
INCLUDE([IsActive],[Description],[TaxDescription],[UserSupplierLimitDescription]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDRequestState] ADD  DEFAULT ((1)) FOR [IsActive]
GO

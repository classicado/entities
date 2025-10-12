USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MDMunicipality]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MDMunicipality](
	[MunicipalityID] [int] NOT NULL,
	[Name] [varchar](50) NOT NULL,
	[Code] [varchar](10) NULL,
	[IsActive] [bit] NOT NULL,
	[EffectiveDate] [datetime] NOT NULL,
	[DistrictID] [int] NULL,
 CONSTRAINT [PK_MDMunicipality] PRIMARY KEY CLUSTERED 
(
	[MunicipalityID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IDX_MDMunicipality_TrackChanges]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IDX_MDMunicipality_TrackChanges] ON [dbo].[MDMunicipality]
(
	[Name] ASC
)
INCLUDE([Code],[IsActive],[EffectiveDate],[DistrictID]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MDMunicipality] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[MDMunicipality] ADD  DEFAULT ('1900-01-01') FOR [EffectiveDate]
GO
ALTER TABLE [dbo].[MDMunicipality]  WITH CHECK ADD  CONSTRAINT [FK_MDMunicipality_MDDistrict] FOREIGN KEY([DistrictID])
REFERENCES [dbo].[MDDistrict] ([DistrictID])
GO
ALTER TABLE [dbo].[MDMunicipality] CHECK CONSTRAINT [FK_MDMunicipality_MDDistrict]
GO

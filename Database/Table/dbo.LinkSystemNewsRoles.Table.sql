USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[LinkSystemNewsRoles]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LinkSystemNewsRoles](
	[SystemNewsID] [int] NOT NULL,
	[RoleID] [int] NOT NULL,
 CONSTRAINT [PK_LinkSystemNewsRoles] PRIMARY KEY CLUSTERED 
(
	[SystemNewsID] ASC,
	[RoleID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[LinkSystemNewsRoles]  WITH CHECK ADD  CONSTRAINT [FK_LinkSystemNewsRoles_SystemNews] FOREIGN KEY([SystemNewsID])
REFERENCES [dbo].[SystemNews] ([SystemNewsID])
GO
ALTER TABLE [dbo].[LinkSystemNewsRoles] CHECK CONSTRAINT [FK_LinkSystemNewsRoles_SystemNews]
GO

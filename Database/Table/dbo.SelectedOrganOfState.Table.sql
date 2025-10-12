USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[SelectedOrganOfState]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SelectedOrganOfState](
	[SelectedOrganOfStateID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](max) NULL,
	[OOSState] [nvarchar](max) NULL,
	[EmployeeCount] [int] NULL,
	[UserId] [int] NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Index [IX_SelectedOrganOfState_UserI_Name_OOSState_EmployeeCount_]    Script Date: 2025-10-12 12:09:41 PM ******/
CREATE NONCLUSTERED INDEX [IX_SelectedOrganOfState_UserI_Name_OOSState_EmployeeCount_] ON [dbo].[SelectedOrganOfState]
(
	[UserId] ASC
)
INCLUDE([Name],[OOSState],[EmployeeCount]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[SelectedOrganOfState] ADD  CONSTRAINT [DF_TESTINGDATA_EmployeeCount]  DEFAULT ((0)) FOR [EmployeeCount]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[GovernmentEmployeeVerificationApproval]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GovernmentEmployeeVerificationApproval](
	[GovernmentEmployeeVerificationApprovalID] [int] IDENTITY(1,1) NOT NULL,
	[GovernmentTypeID] [int] NOT NULL,
	[IsAuthorised] [bit] NOT NULL,
	[Reason] [varchar](100) NULL,
	[CeatedUserID] [int] NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
	[EditUserID] [int] NOT NULL,
	[EditDate] [datetime] NOT NULL,
 CONSTRAINT [PK_GovernmentEmployeeVerificationApproval] PRIMARY KEY CLUSTERED 
(
	[GovernmentEmployeeVerificationApprovalID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[GovernmentEmployeeVerificationApproval] ADD  CONSTRAINT [DF_GovernmentEmployeeVerificationApproval_IsAuthorised]  DEFAULT ((0)) FOR [IsAuthorised]
GO
ALTER TABLE [dbo].[GovernmentEmployeeVerificationApproval]  WITH CHECK ADD  CONSTRAINT [FK_GovernmentEmployeeVerificationApproval_MDGovernmentType] FOREIGN KEY([GovernmentTypeID])
REFERENCES [dbo].[MDGovernmentType] ([GovernmentTypeID])
GO
ALTER TABLE [dbo].[GovernmentEmployeeVerificationApproval] CHECK CONSTRAINT [FK_GovernmentEmployeeVerificationApproval_MDGovernmentType]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  Table [dbo].[MasterTGCSA]    Script Date: 2025-10-12 12:09:40 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MasterTGCSA](
	[MasterTGCSAID] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[MasterAccreditationID] [int] NOT NULL,
	[StatusText] [varchar](50) NOT NULL,
	[StarGrading] [int] NOT NULL,
	[Category] [varchar](50) NOT NULL,
	[SubCategory] [varchar](50) NOT NULL,
	[Url] [varchar](50) NOT NULL,
	[AssessmentDate] [datetime] NULL,
	[ExpiryDate] [datetime] NULL,
	[VerificationDate] [datetime] NULL,
	[MemberID] [varchar](50) NOT NULL,
	[IdentificationNumber] [varchar](50) NOT NULL,
	[CreateDate] [datetime] NOT NULL,
	[CreateUserID] [int] NOT NULL,
	[EditDate] [datetime] NULL,
	[EditUserID] [int] NULL,
 CONSTRAINT [PK_MasterTGCSA] PRIMARY KEY CLUSTERED 
(
	[MasterTGCSAID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[MasterTGCSA]  WITH CHECK ADD  CONSTRAINT [FK_MasterTGCSA_MasterAccreditation] FOREIGN KEY([MasterAccreditationID])
REFERENCES [dbo].[MasterAccreditation] ([MasterAccreditationID])
GO
ALTER TABLE [dbo].[MasterTGCSA] CHECK CONSTRAINT [FK_MasterTGCSA_MasterAccreditation]
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQCommunicationQuestions]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetRFQCommunicationQuestions]
(
    @RFQId int,
	@SupplierNumber varchar(50) = ''
)
AS
BEGIN
	SET NOCOUNT ON;

	Declare @RFQCommunicationQuestions TABLE
	(
	RFQCommunicationQuestionId int,
	Question varchar(max),
	[CreateDate] datetime,
	[SupplierNumber] varchar(50),
	MDRFQCommunicationId int null
	)

	INSERT INTO @RFQCommunicationQuestions
	select
		 r.[RFQCommunicationQuestionId],
		 r.[Question],
		 r.[CreateDate],
		 r.[SupplierNumber],
		 r.[MDRFQCommunicationId]
	 from 
		RFQCommunicationQuestion r
	 WHERE r.RFQId = @RFQId
	 and (r.SupplierNumber = @SupplierNumber or @SupplierNumber = '')

	select
			RFQCommunicationQuestionId,
			Question,
			CreateDate,
			SupplierNumber,
			MDRFQCommunicationId
	From 
		@RFQCommunicationQuestions
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQCommunicationUnAnsweredQuestions]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetRFQCommunicationUnAnsweredQuestions] 
(
    @RFQId int
)
AS
BEGIN
	SET NOCOUNT ON;

	Declare @RFQCommunicationQuestions TABLE
	(
		RFQCommunicationQuestionId int,
		Question varchar(max),
		[CreateDate] datetime,
		[SupplierNumber] varchar(50)
	)

	INSERT INTO @RFQCommunicationQuestions
	select
		 r.[RFQCommunicationQuestionId],
		 r.[Question],
		 r.[CreateDate],
		 r.[SupplierNumber]
	 from 
		RFQCommunicationQuestion r
		left join RFQCommunicationAnswer a on r.RFQCommunicationQuestionId = a.RFQCommunicationQuestionId
	WHERE r.RFQId = @RFQId
	AND a.RFQCommunicationQuestionId is null

	select
			RFQCommunicationQuestionId,
			Question,
			CreateDate,
			SupplierNumber
	From 
		@RFQCommunicationQuestions
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetRFQCommunicationAnsweredQuestions]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetRFQCommunicationAnsweredQuestions]
(
    @RFQId int
)
AS
BEGIN
	SET NOCOUNT ON;

	Declare @RFQCommunicationQuestions TABLE
	(
	RFQCommunicationQuestionId int,
	QCreateDate datetime,
	Answer varchar(max),
	ACreateDate datetime,
	AnsweredBy varchar(500)
	)

	INSERT INTO @RFQCommunicationQuestions
	select
		 distinct q.RFQCommunicationQuestionId,
		 q.CreateDate as QCreateDate,
		 a.Answer,
		 a.CreateDate as ACreateDate,
		 (select top 1 Email from ContactDetails where UserID = a.AnsweredBy) as  AnsweredBy
	 from 
			RFQCommunicationQuestion  q 
			Inner join RFQCommunicationAnswer  a on a.RFQCommunicationQuestionId = q.RFQCommunicationQuestionId
	 WHERE q.RFQId = @RFQId
	 and a.AnsweredBy IS NOT NULL

	select
		RFQCommunicationQuestionId,
		QCreateDate,
		Answer,
		ACreateDate,
		AnsweredBy
	From 
		@RFQCommunicationQuestions
        
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTGetRFQCommunicationAnsweredQuestions2]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create   PROCEDURE [dbo].[RPTGetRFQCommunicationAnsweredQuestions2] --2179
(
   -- @RFQId int
   	@RFQ_Number varchar(50) =NULL
)
AS
BEGIN
	SET NOCOUNT ON;
	DECLARE @RFQID INT = (select distinct top 1 RFQID  from RFQ where OOsRFQCode = @RFQ_Number and Deleted = 0)  -- Newly implimented varibale.....

	Declare @RFQCommunicationQuestions TABLE
	(
	RFQCommunicationQuestionId int,
	QCreateDate datetime,
	Answer varchar(max),
	ACreateDate datetime,
	AnsweredBy varchar(500),
	Question varchar(max),
	Decision varchar(50) null,
	DecisionCreateDate datetime null
	)

	INSERT INTO @RFQCommunicationQuestions
	select
		 distinct q.RFQCommunicationQuestionId,
		 q.CreateDate as QCreateDate,
		 (case when a.Answer is not null then a.Answer
		      else 'No response' end) as Answer,
		 a.CreateDate as ACreateDate,
		 (select top 1 Email from ContactDetails where UserID = a.AnsweredBy) as  AnsweredBy,
		 q.Question,
		 c.Name as Decision,
		 q.DecisionDate as DecisionCreateDate
	 from
			RFQCommunicationQuestion  q
			left join RFQCommunicationAnswer  a   on a.RFQCommunicationQuestionId = q.RFQCommunicationQuestionId
			left join MDRFQCommunication c on c.MDRFQCommunicationId = q.MDRFQCommunicationId
	 WHERE q.RFQId = @RFQId  

	select
		RFQCommunicationQuestionId,
		QCreateDate,
		Answer,
		ACreateDate,
		AnsweredBy,
		Question,
		Decision,
		DecisionCreateDate,
		 ROW_NUMBER() OVER (ORDER BY (SELECT '1')) AS RowID
	From 
		@RFQCommunicationQuestions  
END
GO

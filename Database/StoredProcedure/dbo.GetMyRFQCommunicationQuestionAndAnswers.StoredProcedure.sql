USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetMyRFQCommunicationQuestionAndAnswers]    Script Date: 2025-10-12 12:09:43 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[GetMyRFQCommunicationQuestionAndAnswers] 
(
    @RFQId int,
	@SupplierNumber varchar(50),
    @UserId int
)
AS
BEGIN
	SET NOCOUNT ON;

	Update RFQCommunicationAnswer
	set IsRead = 1
	where RFQId = @RFQId
	and SupplierNumber = @SupplierNumber

	Declare @RFQCommunicationQuestions TABLE
	(
	RFQCommunicationQuestionId int,
	QCreateDate datetime,
	Answer varchar(max),
	ACreateDate datetime
	)

	INSERT INTO @RFQCommunicationQuestions
	select
		 distinct q.RFQCommunicationQuestionId,
		 q.CreateDate as QCreateDate,
		 a.Answer,
		 a.CreateDate as ACreateDate
	 from 
			RFQCommunicationQuestion  q 
			left join RFQCommunicationAnswer  a on a.RFQCommunicationQuestionId = q.RFQCommunicationQuestionId
	 WHERE q.RFQId = @RFQId
	 and q.SupplierNumber = @SupplierNumber
	 and q.CreatedBy = @UserId

	select
		RFQCommunicationQuestionId,
		QCreateDate,
		Answer,
		ACreateDate
	From 
		@RFQCommunicationQuestions
        
END
GO

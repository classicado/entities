USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SubmitQuestionAndAnswer]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SubmitQuestionAndAnswer] 
(
    @RFQId int,
	@SupplierNumber varchar(50),
	@UserId int,
	@QuestionId int,
	@Answer varchar(max),
	@MDRFQCommunicationId int
)
AS
BEGIN

	 SET NOCOUNT ON;

	 --Insert an Answer
	 IF (@Answer IS NOT NULL OR @Answer <> '')
	 BEGIN
		 INSERT INTO [dbo].[RFQCommunicationAnswer]
			   ([Answer]
			   ,[CreateDate]
			   ,[AnsweredBy]
			   ,[RFQId]
			   ,[SupplierNumber]
			   ,[RFQCommunicationQuestionId]
			   ,CreatedBy
			   ,IsRead)
		select 
				@Answer
				,GETDATE()
				,@UserId
				,@RFQId
				,l.SupplierNumber
				,@QuestionId
				,@UserId
				,0
		from LinkSupplierRFQ l
		where l.RFQID = @RFQId
	  END

    IF @MDRFQCommunicationId > 0
	BEGIN
		 --Update Question
		 Update [dbo].[RFQCommunicationQuestion]
		 set [MDRFQCommunicationId] = @MDRFQCommunicationId,
			 DecisionDate = GETDATE()
		 where RFQCommunicationQuestionId = @QuestionId
	END
        
END
GO

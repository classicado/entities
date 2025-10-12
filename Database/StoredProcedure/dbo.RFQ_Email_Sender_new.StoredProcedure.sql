USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RFQ_Email_Sender_new]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[RFQ_Email_Sender_new]
AS
BEGIN
	
	SET NOCOUNT ON;

   WHILE EXISTS(SELECT 1 FROM EmailQueue WHERE Sent = 0)
		BEGIN
			DECLARE @body NVARCHAR(MAX),
					@subject NVARCHAR(255),
					@recipient NVARCHAR(255),
					@queueID INT;

			SELECT TOP 1 
				@queueID = QueueID,
				@recipient = Recipient,
				@subject = Subject,
				@body = Body
			FROM EmailQueue 
			WHERE Sent = 0
			ORDER BY QueueID;
			if @subject is not null
			 begin
				EXEC msdb.dbo.sp_send_dbmail
					@profile_name = 'DBMail',
					@recipients = @recipient,
					@subject = @subject,
					@body = @body,
					@body_format = 'HTML';

				UPDATE EmailQueue SET Sent = 1 WHERE QueueID = @queueID;
			end
		END
END
GO

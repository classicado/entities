USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateRequestState]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Johan Koster
-- Create date: 2015/06/30
-- Description:	Updates a Request state
-- =============================================
CREATE PROCEDURE [dbo].[UpdateRequestState]
    @RequestID INT   
   ,@RequestStateID INT  
   ,@EditUserID INT
   ,@EditDate DATETIME
   ,@SubmitDate DATETIME = null
AS
BEGIN
	SET NOCOUNT ON;

            UPDATE [dbo].[Request]
            SET                
                 [RequestStateID] = @RequestStateID                
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
				,[SubmitDate] = @SubmitDate
            WHERE
                RequestID = @RequestID;
END

GO

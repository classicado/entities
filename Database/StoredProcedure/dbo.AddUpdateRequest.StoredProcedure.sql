USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequest]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a Request
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequest]
    @RequestID INT
   ,@RequestActionID INT
   ,@RequestStateID INT
   ,@CreatedUserID INT
   ,@CreatedDate DATETIME
   ,@EditUserID INT
   ,@EditDate DATETIME
   ,@RequestIDOut INT OUTPUT
   ,@SubmitDate DATETIME = null
AS
BEGIN
	SET NOCOUNT ON;

	--Check to insert
    IF (@RequestID = 0)
        BEGIN
            INSERT INTO [dbo].[Request]
                    ([RequestActionID]
                    ,[RequestStateID]
                    ,[CreatedUserID]
                    ,[CreatedDate]
                    ,[EditUserID]
                    ,[EditDate]
					,[SubmitDate])
            VALUES
                    (@RequestActionID
                    ,@RequestStateID
                    ,@CreatedUserID
                    ,@CreatedDate
                    ,@EditUserID
					,@EditDate
                    ,@SubmitDate);

            SET @RequestIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE [dbo].[Request]
            SET
                 [RequestActionID] = @RequestActionID
                ,[RequestStateID] = @RequestStateID
                ,[CreatedUserID] = @CreatedUserID
                ,[CreatedDate] = @CreatedDate
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
				,[SubmitDate] = @SubmitDate
            WHERE
                RequestID = @RequestID;

            SET @RequestIDOut = @RequestID;
        END
END

GO

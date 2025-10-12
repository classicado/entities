USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestDetail_Test]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		POCO Generator
-- Create date:
-- Description:	Inserts or updates a RequestDetail
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestDetail_Test]
    @RequestDetailID INT
   ,@RequestID INT
   ,@RequestDetailActionID INT
   ,@RequestStateID INT
   ,@CreatedUserID INT
   ,@CreatedDate DATETIME
   ,@EditUserID INT
   ,@EditDate DATETIME
   ,@RequestDetailIDOut INT OUTPUT
   ,@AllowRemove Bit = 0
AS
BEGIN
    SET NOCOUNT ON;

	--Check to insert
    IF (@RequestDetailID = 0)
        BEGIN
            INSERT  INTO [dbo].[RequestDetail] WITH (ROWLOCK)  
				([RequestID]
				,[RequestDetailActionID]
				,[RequestStateID]
				,[CreatedUserID]
				,[CreatedDate]
				,[EditUserID]
				,[EditDate]
				,[AllowRemove])
            VALUES
                (@RequestID
                ,@RequestDetailActionID
                ,@RequestStateID
                ,@CreatedUserID
                ,@CreatedDate
                ,@EditUserID
                ,@EditDate
				,@AllowRemove);

            SET @RequestDetailIDOut = SCOPE_IDENTITY();
        END
    ELSE
        BEGIN
            UPDATE [dbo].[RequestDetail] WITH (ROWLOCK)  
            SET
                 [RequestID] = @RequestID
                ,[RequestDetailActionID] = @RequestDetailActionID
                ,[RequestStateID] = @RequestStateID
                ,[CreatedUserID] = @CreatedUserID
                ,[CreatedDate] = @CreatedDate
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
				,[AllowRemove] = @AllowRemove
            WHERE 
                [RequestDetailID] = @RequestDetailID;

            SET @RequestDetailIDOut = @RequestDetailID;
        END
END
GO

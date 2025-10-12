USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[UpdateDetailState]    Script Date: 2025-10-12 12:09:45 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Johan Koster
-- Create date: 2015/06/30
-- Description:	Updates a RequestDetail
-- =============================================
CREATE PROCEDURE [dbo].[UpdateDetailState]
    @RequestDetailID INT
   ,@RequestStateID INT
   ,@EditUserID INT
   ,@EditDate DATETIME
AS
BEGIN
    SET NOCOUNT ON;

            UPDATE [dbo].[RequestDetail]
            SET
                [RequestStateID] = @RequestStateID                
                ,[EditUserID] = @EditUserID
                ,[EditDate] = @EditDate
            WHERE 
                [RequestDetailID] = @RequestDetailID;
    
END

GO

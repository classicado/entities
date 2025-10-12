USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SubmitQuestion]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SubmitQuestion] 
(
    @RFQId int,
      @SupplierNumber varchar(50),
      @UserId int,
      @Question varchar(max)
)
AS
BEGIN

       SET NOCOUNT ON;
     INSERT INTO [dbo].[RFQCommunicationQuestion]
           ([Question]
           ,[CreateDate]
           ,[CreatedBy]
           ,[RFQId]
           ,[SupplierNumber])
     VALUES
           (@Question
           ,GETDATE()
           ,@UserId
           ,@RFQId
           ,@SupplierNumber)
        
END
GO

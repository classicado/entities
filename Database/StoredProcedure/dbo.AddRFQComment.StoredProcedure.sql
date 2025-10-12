USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddRFQComment]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date: 
-- Description:	
-- Usage: EXEC 
-- Usage: EXEC
-- =============================================
CREATE PROCEDURE [dbo].[AddRFQComment]
   @CSDRFQCode uniqueidentifier,
   @UserID int,
   @comment varchar(Max)
AS
BEGIN

	BEGIN TRANSACTION [Tran1]

		BEGIN TRY
					-- Add comment
						IF(@Comment IS NOT NULL)
						BEGIN
							INSERT INTO [dbo].[RFQComment]
							   ([CreatedUserId]
							   ,[CreatedDate]
							   ,[EditUserID]
							   ,[EditDate]
							   ,[IsActive]
							   ,[Deleted]
							   ,[Comment]
							   ,[CSDRFQCode])
						 VALUES
							   (@UserID
							   ,GETDATE()
							   ,NULL
							   ,NULL
							   ,1
							   ,0
							   ,@comment
							   ,@CSDRFQCode)
						END

			 COMMIT TRANSACTION [Tran1]

	  END TRY
	  BEGIN CATCH

		  ROLLBACK TRANSACTION [Tran1]

	  END CATCH
	  
END

--select  * from RFQ
--where Title = 'ij9'

--select * from RFQComment
--where CSDRFQCode = '11329D91-66AF-4BDA-B171-04BDF130416E'
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[SetUserSupplierLimit]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE procedure [dbo].[SetUserSupplierLimit]
@userid as numeric(18),
@FinalActiveSupplierLimit as numeric(18),
@FinalInactiveSupplierLimit as numeric(18),
@CreatedUserID as numeric(18),
@TFSNumber varchar(1000)
as
	begin
			if exists(select * from [UserSupplierLimit] where [UserID]=@userid)
			begin
				Update [dbo].[UserSupplierLimit] set 
				[FinalActiveSupplierLimit]=@FinalActiveSupplierLimit,
				FinalInactiveSupplierLimit = @FinalInactiveSupplierLimit,
				EditDate = GETDATE(),
				EditUserID = @CreatedUserID,
				 TFSNumber = @TFSNumber
				 where [UserID]=@userid
			end
			else
				begin
					insert into dbo.[UserSupplierLimit]
					([EditUserID]
					  ,[EditDate]
					  ,[CreatedUserID]
					  ,[CreatedDate]
					  ,[IsActive]
					  ,[UserID]
					  ,[FinalActiveSupplierLimit]
					  ,[FinalInactiveSupplierLimit]
					  ,TFSNumber
					  ) 
					  values (@CreatedUserID,GETDATE(),@CreatedUserID,GETDATE(),'1',	  @userid,@FinalActiveSupplierLimit,@FinalInactiveSupplierLimit, @TFSNumber)
			end

			-- NOw update the audit/log table
			insert into dbo.[UserSupplierLimitLog]
					( 
					  UserSupplierLimitID
					  ,[EditUserID]
					  ,[EditDate]
					  ,[CreatedUserID]
					  ,[CreatedDate]
					  ,[IsActive]
					  ,[UserID]
					  ,[FinalActiveSupplierLimit]
					  ,[FinalInactiveSupplierLimit]
					  ,TFSNumber
					  ) 
			Select  [EditUserID]
					  ,UserSupplierLimitID
					  ,[EditDate]
					  ,[CreatedUserID]
					  ,[CreatedDate]
					  ,[IsActive]
					  ,[UserID]
					  ,[FinalActiveSupplierLimit]
					  ,[FinalInactiveSupplierLimit]
					  ,TFSNumber
			from UserSupplierLimit where Userid = @userid 

			 

	 end
GO

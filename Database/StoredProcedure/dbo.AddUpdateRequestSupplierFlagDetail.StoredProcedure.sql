USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateRequestSupplierFlagDetail]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateRequestSupplierFlagDetail]
(
	@RequestSupplierFlagDetailID Int,
	@RequestSupplierFlagID Int,
	@SupplierFlagDetailID Int,
	@Value Varchar(max),
	@IsActive Bit,
	@EditUser int,
	@CreatedUserID Int,
	@RequestSupplierFlagDetailIDOut int output
)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    if(@RequestSupplierFlagDetailID = 0)
	begin
		INSERT INTO [dbo].[RequestSupplierFlagDetail]
			   ([RequestSupplierFlagID]
			   ,[SupplierFlagDetailID]
			   ,[Value]
			   ,[IsActive]
			   ,[EditDate]
			   ,[EditUser]
			   ,[CreatedDate]
			   ,[CreatedUserID])
		 VALUES
			   (@RequestSupplierFlagID
			   ,@SupplierFlagDetailID
			   ,@Value
			   ,@IsActive
			   ,getdate()
			   ,@EditUser
			   ,getdate()
			   ,@CreatedUserID)

		set @RequestSupplierFlagDetailIDOut = SCOPE_IDENTITY()
	end
	else begin
		UPDATE [dbo].[RequestSupplierFlagDetail]
		   SET [RequestSupplierFlagID] = @RequestSupplierFlagID
			  ,[SupplierFlagDetailID] = @SupplierFlagDetailID
			  ,[Value] = @Value
			  ,[IsActive] = @IsActive
			  ,[EditDate] = getdate()
			  ,[EditUser] = @EditUser
			  ,[CreatedUserID] = @CreatedUserID
		 WHERE
			RequestSupplierFlagDetailID = @RequestSupplierFlagDetailID

		SET @RequestSupplierFlagDetailIDOut = @RequestSupplierFlagDetailID
	end
END
GO

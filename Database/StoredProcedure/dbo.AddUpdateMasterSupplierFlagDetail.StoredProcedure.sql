USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMasterSupplierFlagDetail]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMasterSupplierFlagDetail]
(
	@MasterSupplierFlagDetailID Int,
	@MasterSupplierFlagID Int,
	@SupplierFlagDetailID Int,
	@Value Varchar(max),
	@IsActive bit,
	@EditUser Int,
	@CreatedUserID Int,
	@MasterSupplierFlagDetailIDOut Int Output
)
AS
BEGIN
	SET NOCOUNT ON;

    IF(@MasterSupplierFlagDetailID = 0)
	BEGIN
		INSERT INTO [dbo].[MasterSupplierFlagDetail]
			   ([MasterSupplierFlagID]
			   ,[SupplierFlagDetailID]
			   ,[Value]
			   ,[IsActive]
			   ,[EditDate]
			   ,[EditUser]
			   ,[CreatedDate]
			   ,[CreatedUserID])
		 VALUES
			   (@MasterSupplierFlagID
			   ,@SupplierFlagDetailID
			   ,@Value
			   ,@IsActive
			   ,Getdate()
			   ,@EditUser
			   ,Getdate()
			   ,@CreatedUserID)

		SET @MasterSupplierFlagDetailIDOut = SCOPE_IDENTITY()
	END
	ELSE BEGIN
		UPDATE [dbo].[MasterSupplierFlagDetail]
		   SET [MasterSupplierFlagID] = @MasterSupplierFlagID
			  ,[SupplierFlagDetailID] = @SupplierFlagDetailID
			  ,[Value] = @Value
			  ,[IsActive] = @IsActive
			  ,[EditDate] = getdate()
			  ,[EditUser] = @EditUser
			  ,[CreatedUserID] = @CreatedUserID
		 WHERE
			MasterSupplierFlagDetailID = @MasterSupplierFlagDetailID

		SET @MasterSupplierFlagDetailIDOut = @MasterSupplierFlagDetailID
	END
END
GO

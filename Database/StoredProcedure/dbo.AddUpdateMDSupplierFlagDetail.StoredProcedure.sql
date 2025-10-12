USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateMDSupplierFlagDetail]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateMDSupplierFlagDetail]
(
	@SupplierFlagDetailID int,
	@Description varchar(500),
	@EventCode Varchar(100),
	@IsActive bit,
	@EffectiveDate datetime,
	@SupplierFlagDetailIDOut int output
)
AS
BEGIN
	SET NOCOUNT ON;

    IF(@SupplierFlagDetailID = 0)
	BEGIN
		INSERT INTO [dbo].[MDSupplierFlagDetail]
			   ([SupplierFlagDetailID]
			   ,[EventCode]
			   ,[Description]
			   ,[IsActive]
			   ,[EffectiveDate])
		 VALUES
			   (@SupplierFlagDetailID
			   ,@EventCode
			   ,@Description
			   ,@IsActive
			   ,@EffectiveDate)

		SET @SupplierFlagDetailIDOut = SCOPE_IDENTITY()
	END
	ELSE BEGIN
		UPDATE [dbo].[MDSupplierFlagDetail]
		   SET [SupplierFlagDetailID] = @SupplierFlagDetailID
			  ,[EventCode] = @EventCode
			  ,[Description] = @Description
			  ,[IsActive] = @IsActive
			  ,[EffectiveDate] = @EffectiveDate
		 WHERE
			SupplierFlagDetailID = @SupplierFlagDetailID

		SET @SupplierFlagDetailIDOut = @SupplierFlagDetailID
	END
END
GO

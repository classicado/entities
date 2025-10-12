USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddBulkRFQItemDetail]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- Author:		Abram Chesa Mmako
-- Create date: 20-04-2022
-- Description:	
-- =============================================
CREATE   PROCEDURE [dbo].[AddBulkRFQItemDetail]
(
    @TempTable AS [dbo].[GenericThreeColTable] READONLY
    ,@UserID int,
    @CountRows int Output,
    @UpdatedRows int Output
)
AS
BEGIN
	SET NOCOUNT ON;

	Declare @userOoSId int;

	SELECT Top 1 @userOoSId = [OrganOfStateID]      
	FROM [LinkOrganOfStateUser]
	WHERE  UserID = @UserID
	
	select  
		ROW_NUMBER() over(order by t.ItemCode) as rowNumber,
		t.ItemCode,
		t.IsActive,
		t.ItemDescription
		Into #tempTable
		from @TempTable t

	DECLARE @Rows int = 0;
	DECLARE @UpRows int = 0;
	declare @index int =0, @max int
	set @max = (select max(rowNumber) from #tempTable)

	while(@index < @max)
		begin

			set @index = @index + 1
 
			DECLARE @rowNumber int
			DECLARE @ItemCode varchar(1000)
			DECLARE @IsActive bit
			DECLARE @ItemDescription varchar(1000)

			select 
				@rowNumber = rowNumber,
				@ItemCode = ItemCode,
				@ItemDescription = ItemDescription,
				@IsActive = IsActive
			from #tempTable
			where rowNumber = @index

			
			--add new record
			IF Not Exists(select 1 from RFQItemDetail  where ItemCode = @ItemCode AND OoSId = @userOoSId)
			BEGIN
				--IF Not Exists(select Description from RFQItemDetail  where OoSId = @userOoSId AND [Description] = @ItemDescription) 
				--BEGIN
						INSERT INTO [dbo].[RFQItemDetail]
								([OoSId]
								,[ItemCode]
								,[Description]
								,[IsActive]
								,[CreateUserId]
								,[CreateDate]
								,[Deleted]
								,EditDate
								,EditUserId)
						Values(
							@userOoSId 
						   ,@ItemCode
						   ,@ItemDescription
						   ,@IsActive
						   ,@UserID
						   ,GETDATE()
						   ,0
						   ,GETDATE()
						   ,@UserID 
						)
						set @Rows = @Rows + 1
				--END
			END
            ELSE IF Exists(select 1 from RFQItemDetail  where ItemCode = @ItemCode   and OoSId = @userOoSId)
				BEGIN
				/*
					IF Not Exists(select Description from RFQItemDetail  where OoSId = @userOoSId AND [Description] = @ItemDescription) 
					Begin
						update [dbo].[RFQItemDetail]
							set [Description] = @ItemDescription,
								IsActive = @IsActive,
								EditDate = GETDATE(),
								EditUserId = @UserID  
						where ItemCode = @ItemCode	  
						and OoSId = @userOoSId

						set @UpRows = @UpRows + 1
					END
					ELSE */
					IF Exists(select 1 from RFQItemDetail  where OoSId = @userOoSId AND [Description] = @ItemDescription AND [ItemCode] = @ItemCode) 
					BEGIN
							update [dbo].[RFQItemDetail]
							set [Description] = @ItemDescription,
								IsActive = @IsActive,
								EditDate = GETDATE(),
								EditUserId = @UserID  
						where ItemCode = @ItemCode	  
						and OoSId = @userOoSId

						set @UpRows = @UpRows + 1
					END
				END
		End

		set @CountRows = @Rows;
		set @UpdatedRows = @UpRows;

	SELECT @CountRows, @UpdatedRows
END
GO

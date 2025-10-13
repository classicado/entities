USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddRFQQuotationFile]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Abram Mmako
-- Create date:
-- Description:	Inserts SupplierRestrictionFile
-- =============================================
CREATE   PROCEDURE [dbo].[AddRFQQuotationFile]
(
    @RFQID int,
    @FileSize int,
    @FileURL varchar(max),
    @CreatedUserID int,
	@SupplierNumber varchar(50),
	@RFQFileID int
)
AS
BEGIN
	SET NOCOUNT ON;

	
		BEGIN TRANSACTION;

	IF @FileSize > 0
	BEGIN
	 INSERT INTO [dbo].[RFQQuotationFile]
           ([CreatedUserId]
           ,[CreatedDate]
           ,[IsActive]
           ,[Deleted]
           ,[FileSize]
           ,[FileURL]
           ,[RFQID]
		   ,SupplierNumber
		   ,RFQFileID)
     VALUES
           (@CreatedUserID
           ,GETDATE()
           ,1
           ,0
           ,@FileSize
           ,@FileURL
           ,@RFQID
		   ,@SupplierNumber
		   ,@RFQFileID)
				

	END

	COMMIT TRANSACTION;

END
GO

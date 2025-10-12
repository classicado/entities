USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddSupplierToReportSearchResults]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Adolf Mapadimeng
-- Create date:
-- Description:	Inserts or updates a SearchResults
-- =============================================
CREATE PROCEDURE [dbo].[AddSupplierToReportSearchResults]
(
    @UserID int, 
    @SupplierNumber varchar(20), 
    @Add bit 
    
)
AS
BEGIN
	SET NOCOUNT ON;
 
	--Update the search 
	UPDATE [dbo].[SearchResults]
	SET  AddToReport = @Add  
	WHERE
	[UserID] = @UserID and
	[SupplierNumber] = @SupplierNumber    
 
	--log the action to add supplier to the report
	INSERT INTO [dbo].[AddSupplierToReportSearchResultsLog]
	(
		[UserID],
		[SupplierNumber],
		[AddToReport],
		[CreatedUserID],
		[CreatedDate],
		[EditUserID],
		[EditDate],
		[Deleted]
    
	)
	VALUES
	(
		@UserID,
		@SupplierNumber,
		@Add,
		@UserID,
		GETDATE(),
		@UserID,
		GETDATE(),
		0
    
	)
	

END

--select * from [SearchResults]
--ALTER TABLE SearchResults Add AddToReport bit  NOT NULL DEFAULT(0)
--GO
GO

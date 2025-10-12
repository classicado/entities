USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkedContactType]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:	
-- Create date:
-- Description:	
-- =============================================
 --[dbo].[GetLinkedContactType] 9053,5622  
CREATE PROCEDURE [dbo].[GetLinkedContactType]
(
	 @RequestContactID INT
	,@MasterContactID INT
)
AS
BEGIN
	SET NOCOUNT ON;
	
	IF @RequestContactID > 0 
	BEGIN 
		SELECT DISTINCT 
			mdct.ContactTypeID
			,mdct.Name ContactType
		 FROM  LinkRequestContactType lrct WITH (NOLOCK) 
			   INNER JOIN MDContactType mdct WITH (NOLOCK) ON  lrct.ContactTypeID = mdct.ContactTypeID 
		WHERE 
			 lrct.RequestContactID = @RequestContactID
	END
	ELSE IF @MasterContactID > 0
	BEGIN 
		SELECT DISTINCT
			   mdct.ContactTypeID
			  ,mdct.Name ContactType
		  FROM  LinkMasterContactType lmct WITH (NOLOCK)
			   JOIN MDContactType mdct WITH (NOLOCK) ON lmct.ContactTypeID = mdct.ContactTypeID 
		 WHERE
				lmct.MasterContactID = @MasterContactID
	END
END

GO

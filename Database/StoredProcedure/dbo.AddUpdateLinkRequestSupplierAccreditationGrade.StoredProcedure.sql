USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierAccreditationGrade]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Inserts or updates a LinkRequestAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierAccreditationGrade]
    @RequestAccreditationID INT
   ,@AccreditationGradeID INT
   ,@LinkRequestSupplierAccreditationGradeIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	INSERT INTO [dbo].LinkRequestSupplierAccreditationGrade
		(RequestSupplierAccreditationID
		,AccreditationGradeID)
	VALUES
		(@RequestAccreditationID
		,@AccreditationGradeID);	

	 SELECT @LinkRequestSupplierAccreditationGradeIDOut = SCOPE_IDENTITY()	
END
GO

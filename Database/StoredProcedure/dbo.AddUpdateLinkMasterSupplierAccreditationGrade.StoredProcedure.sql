USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierAccreditationGrade]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Inserts or updates a LinkMasterAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierAccreditationGrade]
    @MasterAccreditationID INT
   ,@AccreditationGradeID INT
   ,@LinkMasterSupplierAccreditationGradeIDOut INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

	INSERT INTO [dbo].LinkMasterSupplierAccreditationGrade
		(MasterSupplierAccreditationID
		,AccreditationGradeID)
	VALUES
		(@MasterAccreditationID
		,@AccreditationGradeID);	

	 SELECT @LinkMasterSupplierAccreditationGradeIDOut = SCOPE_IDENTITY()	
END
GO

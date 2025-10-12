USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkMasterSupplierAccreditationClass]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Inserts or updates a LinkMasterAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkMasterSupplierAccreditationClass]
    @LinkMasterSupplierAccreditationGradeID INT
   ,@AccreditationClassID INT
AS
BEGIN
    SET NOCOUNT ON;

	 INSERT INTO [dbo].LinkMasterSupplierAccreditationClass
			(LinkMasterSupplierAccreditationGradeID
			,AccreditationClassID)
        VALUES
			(@LinkMasterSupplierAccreditationGradeID
			,@AccreditationClassID);	
END
GO

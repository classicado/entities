USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[AddUpdateLinkRequestSupplierAccreditationClass]    Script Date: 2025-10-12 12:09:41 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Inserts or updates a LinkRequestAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[AddUpdateLinkRequestSupplierAccreditationClass]
    @LinkRequestSupplierAccreditationGradeID INT
   ,@AccreditationClassID INT
AS
BEGIN
    SET NOCOUNT ON;

	 INSERT INTO [dbo].LinkRequestSupplierAccreditationClass
			(LinkRequestSupplierAccreditationGradeID
			,AccreditationClassID)
        VALUES
			(@LinkRequestSupplierAccreditationGradeID
			,@AccreditationClassID);
			
END
GO

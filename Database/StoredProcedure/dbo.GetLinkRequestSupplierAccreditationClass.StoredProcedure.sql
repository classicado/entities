USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierAccreditationClass]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Gets LinkRequestAccreditationClass details
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierAccreditationClass]
    @RequestAccreditationGradeID INT
AS
BEGIN
    SET NOCOUNT ON;

	SELECT 
		 c.AccreditationClassID
	FROM 
		 [dbo].LinkRequestSupplierAccreditationClass c WITH (NOLOCK)  
	WHERE 
		 c.LinkRequestSupplierAccreditationGradeID = @RequestAccreditationGradeID
END
GO

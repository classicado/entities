USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkRequestSupplierAccreditationGrade]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Gets LinkRequestAccreditationGrade details
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkRequestSupplierAccreditationGrade]
    @RequestAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;

	SELECT 
		 LinkRequestSupplierAccreditationGradeID
		,RequestSupplierAccreditationID
		,AccreditationGradeID
	FROM 
		[dbo].LinkRequestSupplierAccreditationGrade WITH (NOLOCK)
	WHERE 
		RequestSupplierAccreditationID = @RequestAccreditationID
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkRequestSupplierAccreditationClass]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Inserts or updates a LinkRequestAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkRequestSupplierAccreditationClass]
    @RequestAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED

		DELETE c
		FROM 
		[dbo].[LinkRequestSupplierAccreditationGrade] g 
		INNER JOIN [dbo].[LinkRequestSupplierAccreditationClass] c ON g.LinkRequestSupplierAccreditationGradeID = c.LinkRequestSupplierAccreditationGradeID
		WHERE g.RequestSupplierAccreditationID = @RequestAccreditationID
END
GO

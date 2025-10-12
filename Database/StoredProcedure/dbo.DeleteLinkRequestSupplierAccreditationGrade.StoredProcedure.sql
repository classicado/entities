USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkRequestSupplierAccreditationGrade]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Inserts or updates a DeleteLinkRequestSupplierAccreditationGrade
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkRequestSupplierAccreditationGrade]
    @RequestAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;

		DELETE
		FROM [dbo].[LinkRequestSupplierAccreditationGrade] 
		WHERE RequestSupplierAccreditationID = @RequestAccreditationID
END
GO

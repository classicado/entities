USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkMasterSupplierAccreditationGrade]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Inserts or updates a DeleteLinkMasterSupplierAccreditationGrade
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkMasterSupplierAccreditationGrade]
    @MasterAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;

		DELETE
		FROM [dbo].[LinkMasterSupplierAccreditationGrade] 
		WHERE MasterSupplierAccreditationID = @MasterAccreditationID
END
GO

USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[DeleteLinkMasterSupplierAccreditationClass]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Sifikile Sokutu
-- Create date:
-- Description:	Inserts or updates a LinkMasterAccreditation
-- =============================================
CREATE PROCEDURE [dbo].[DeleteLinkMasterSupplierAccreditationClass]
    @MasterAccreditationID INT
AS
BEGIN
    SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED

		DELETE c
		FROM [dbo].[LinkMasterSupplierAccreditationGrade] g
			 INNER JOIN [dbo].[LinkMasterSupplierAccreditationClass] c ON g.LinkMasterSupplierAccreditationGradeID = c.LinkMasterSupplierAccreditationGradeID
		WHERE g.MasterSupplierAccreditationID = @MasterAccreditationID
END
GO

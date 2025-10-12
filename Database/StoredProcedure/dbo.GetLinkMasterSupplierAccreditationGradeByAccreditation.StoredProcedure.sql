USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierAccreditationGradeByAccreditation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierAccreditationGradeByAccreditation]
(
	@MasterSupplierAccreditationID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

   SELECT
		LinkMasterSupplierAccreditationGradeID,
		MasterSupplierAccreditationID,
		AccreditationGradeID
	FROM
		LinkMasterSupplierAccreditationGrade
	WHERE
		MasterSupplierAccreditationID = @MasterSupplierAccreditationID
END
GO

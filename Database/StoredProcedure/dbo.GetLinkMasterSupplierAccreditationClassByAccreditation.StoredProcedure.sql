USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[GetLinkMasterSupplierAccreditationClassByAccreditation]    Script Date: 2025-10-12 12:09:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Dezi Van Vuuren
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [dbo].[GetLinkMasterSupplierAccreditationClassByAccreditation]
(
	@MasterSupplierAccreditationID Int
)
AS
BEGIN
	SET NOCOUNT ON;
	SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
    
	select
		c.LinkMasterSupplierAccreditationClassID,
		c.AccreditationClassID
	from LinkMasterSupplierAccreditationGrade g
		 INNER JOIN LinkMasterSupplierAccreditationClass c ON g.LinkMasterSupplierAccreditationGradeID = c.LinkMasterSupplierAccreditationGradeID
	where
		g.MasterSupplierAccreditationID = @MasterSupplierAccreditationID
END
GO

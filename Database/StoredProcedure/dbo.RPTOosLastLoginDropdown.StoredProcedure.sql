USE [CentralSupplierMaster_Prod]
GO
/****** Object:  StoredProcedure [dbo].[RPTOosLastLoginDropdown]    Script Date: 2025-10-12 12:09:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =======================================================================
-- Author:		Thuli Chamane
-- Create date: 
-- Description:	Get Supplier Address Data per supplier
--EXEC [dbo].[RPTOosLastLoginDropdown]

-- =======================================================================

CREATE PROCEDURE [dbo].[RPTOosLastLoginDropdown]
 @loggedUser int

AS
    BEGIN
        SET NOCOUNT ON;
				SET transaction isolation level read uncommitted;
										            







		-- Get Supplier Identification ID --
		SELECT  DISTINCT a.GovernmentTypeid, a.name 
		  FROM  MDGovernmentType a
	INNER JOIN  [LinkOrganOfStateUser] b
		    ON  b.OrganOfStateID = a.[GovernmentTypeID]
		   AND  b.userid = @loggedUser
	  ORDER BY  [name]




END

GO
